{
  pkgs ? import <nixpkgs> { },
  cmd ? [
    "bash"
    "-l"
  ],
  extraPackages ? [ ],
  extraMounts ? [ ],
  extraEnv ? { },
  containerHome ? "/home/sandbox",
}:

let
  sandboxTools = pkgs.buildEnv {
    name = "sandbox-tools";
    paths =
      with pkgs;
      [
        bashInteractive
        coreutils
        cacert
        findutils
      ]
      ++ extraPackages;
  };

  minimalRootfs = pkgs.runCommand "minimal-nix-rootfs" { } ''
    mkdir -p $out/bin $out/etc $out/nix/store $out/tmp $out/workspace "$out${containerHome}"
    ln -s ${sandboxTools}/bin/bash $out/bin/sh
    ln -s ${sandboxTools}/bin/bash $out/bin/bash

    cat > $out/etc/passwd <<EOF
    root:x:0:0:root:/root:/bin/sh
    sandbox:x:1000:1000:sandbox:${containerHome}:/bin/sh
    EOF

    cat > $out/etc/group <<'EOF'
    root:x:0:
    sandbox:x:1000:
    EOF
  '';

  quotedCmd = pkgs.lib.escapeShellArgs cmd;

  extraMountMkdirs = pkgs.lib.concatMapStringsSep "\n" (
    m: "${pkgs.coreutils}/bin/mkdir -p \"$ROOTFS${m.dst}\""
  ) extraMounts;

  extraMountArgs = pkgs.lib.concatMapStringsSep " " (
    m:
    let
      mode = if (m.readonly or false) then ",ro" else "";
    in
    "--mount \"type=bind,src=${pkgs.lib.escapeShellArg m.src},dst=${pkgs.lib.escapeShellArg m.dst}${mode}\""
  ) extraMounts;

  extraEnvArgs = pkgs.lib.concatStringsSep " " (
    pkgs.lib.mapAttrsToList (
      k: v: "--env ${pkgs.lib.escapeShellArg k}=${pkgs.lib.escapeShellArg v}"
    ) extraEnv
  );

  runSandboxPod = pkgs.writeShellScript "run-sandbox-pod" ''
    set -euo pipefail

    ROOTFS=$(${pkgs.coreutils}/bin/mktemp -d)
    cleanup() {
      ${pkgs.coreutils}/bin/rm -rf "$ROOTFS"
    }
    trap cleanup EXIT

    ${pkgs.coreutils}/bin/cp -rL ${minimalRootfs}/. "$ROOTFS/"
    ${pkgs.coreutils}/bin/chmod -R u+w "$ROOTFS"

    pod_cmd=(${quotedCmd})

    if [ "''${pod_cmd[0]:-}" = "bash" ]; then
      pod_cmd[0]="${sandboxTools}/bin/bash"
    fi

    tty_args=()
    if [ -t 0 ]; then
      tty_args=(-it)
    fi

    host_uid="$(${pkgs.coreutils}/bin/id -u)"
    host_gid="$(${pkgs.coreutils}/bin/id -g)"

    ${extraMountMkdirs}

    host_profile_bins=""
    host_user="''${USER:-$(${pkgs.coreutils}/bin/id -un)}"
    for prof in \
      "/run/current-system/sw" \
      "/etc/profiles/per-user/$host_user"; do
      if [ -e "$prof/bin" ]; then
        while IFS= read -r target; do
          case "$target" in
            /nix/store/*)
              if [ -e "$target" ]; then
                bin_dir="$(${pkgs.coreutils}/bin/dirname "$target")"
                case ":$host_profile_bins:" in
                  *":$bin_dir:"*) ;;
                  *) host_profile_bins="''${host_profile_bins:+$host_profile_bins:}$bin_dir" ;;
                esac
              fi
              ;;
          esac
        done < <(${pkgs.findutils}/bin/find "$prof/bin" -maxdepth 1 -type l -exec ${pkgs.coreutils}/bin/readlink -f {} + || true)
      fi
    done

    sandbox_path="${sandboxTools}/bin''${host_profile_bins:+:$host_profile_bins}"

    exec podman run --rm "''${tty_args[@]}" \
      --security-opt=no-new-privileges \
      --cap-drop=ALL \
      --network=host \
      --name "nix-agent-pod-$$" \
      --hostname nix-sandbox \
      --userns=keep-id \
      --user "$host_uid:$host_gid" \
      --mount "type=bind,src=/nix/store,dst=/nix/store,ro" \
      --mount "type=bind,src=$PWD,dst=/workspace" \
      ${extraMountArgs} \
      --workdir /workspace \
      --env PATH="$sandbox_path" \
      --env HOME="${containerHome}" \
      --env SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" \
      --env NIX_SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" \
      ${extraEnvArgs} \
      --rootfs "$ROOTFS" \
      "''${pod_cmd[@]}"
  '';
in
pkgs.mkShell {
  packages = [
    pkgs.podman
  ];

  shellHook = ''
    exec ${runSandboxPod}
  '';
}
