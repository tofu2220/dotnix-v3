#!/usr/bin/env bash
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/hosts/t14" "$tmp/bin"
cat > "$tmp/bin/nixos-generate-config" <<'EOF'
#!/usr/bin/env bash
test "$1" = --show-hardware-config
printf 'generated configuration\n'
EOF
chmod +x "$tmp/bin/nixos-generate-config"
export PATH="$tmp/bin:$PATH"

if [ ! -f "$root/hardware" ]; then
  echo "FAIL: hardware script is missing" >&2
  exit 1
fi
cp "$root/hardware" "$tmp/hardware"
chmod +x "$tmp/hardware"

"$tmp/hardware" t14
test "$(cat "$tmp/hosts/t14/hardware-configuration.nix")" = "generated configuration"
printf 'existing configuration\n' > "$tmp/hosts/t14/hardware-configuration.nix"
printf 'n\n' | "$tmp/hardware" t14 || true
test "$(cat "$tmp/hosts/t14/hardware-configuration.nix")" = "existing configuration"
printf 'y\n' | "$tmp/hardware" t14
test "$(cat "$tmp/hosts/t14/hardware-configuration.nix")" = "generated configuration"
if "$tmp/hardware" || "$tmp/hardware" missing || "$tmp/hardware" ../escape; then
  echo "FAIL: invalid host accepted" >&2
  exit 1
fi
echo "hardware tests passed"
