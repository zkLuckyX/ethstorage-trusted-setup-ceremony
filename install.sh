#!/usr/bin/env bash
set -e
echo "Installing dependencies for ethstorage-trusted-setup-ceremony..."
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js not found. Please install Node.js v16+ and npm."
  exit 1
fi
npm install
echo "To install CLI globally (so 'ethsc' is available):"
echo "  sudo npm install -g ."
echo "Done."
