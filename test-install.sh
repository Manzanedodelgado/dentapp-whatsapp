#!/bin/bash
echo "=== Testing npm install ==="
npm install --legacy-peer-deps --verbose
echo ""
echo "=== Checking installed packages ==="
ls -la node_modules/@whiskeysockets/ || echo "Baileys NOT installed"
ls -la node_modules/@hapi/ || echo "@hapi NOT installed"
echo ""
echo "=== Checking package.json ==="
cat package.json
