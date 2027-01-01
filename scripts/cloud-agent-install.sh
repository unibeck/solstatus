#!/usr/bin/env bash
set -euo pipefail

export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
  . "$NVM_DIR/nvm.sh"
else
  curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
  . "$NVM_DIR/nvm.sh"
fi

nvm install
nvm alias default "$(tr -d '[:space:]' < .nvmrc)"
export PATH="$(dirname "$(nvm which default)"):$HOME/.nub/bin:$PATH"
hash -r

# Keep the cloud-agent Nub install on the same pin as package.json.
nub_version="$(sed -n 's/.*"packageManager": "nub@\([^"]*\)".*/\1/p' package.json | head -n 1)"
if [ -z "$nub_version" ]; then
  echo "package.json packageManager must be nub@<version>" >&2
  exit 1
fi

if ! command -v nub >/dev/null 2>&1 || [ "$(nub --version | awk 'NR==1{print $1}' | tr -d 'v')" != "$nub_version" ]; then
  curl -fsSL https://nubjs.com/install.sh | bash -s "$nub_version"
  export PATH="$HOME/.nub/bin:$PATH"
fi

nub install --frozen-lockfile
