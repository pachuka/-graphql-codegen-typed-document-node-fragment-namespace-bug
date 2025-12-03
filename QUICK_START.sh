#!/bin/bash
set -e

echo "========================================"
echo "Typed Document Node Fragment Bug Repro"
echo "========================================"
echo ""
echo "Step 1: Install dependencies"
npm install

echo ""
echo "Step 2: Generate code (will create buggy generated.ts)"
npm run codegen

echo ""
echo "Step 3: Try to compile (will fail with TS2694 errors)"
echo "Looking for: 'Namespace has no exported member ...Fragment'"
echo ""
npm run build || true

echo ""
echo "========================================"
echo "To verify the bug, check:"
echo "========================================"
echo ""
echo "grep 'DocumentNode<Types\\..*Fragment' generated.ts"
echo ""
echo "You should see lines like:"
echo "  as unknown as DocumentNode<Types.UserProfileFragmentFragment, unknown>"
echo ""
echo "These should NOT have the 'Types.' prefix since fragments are local."
echo ""
echo "========================================"
echo "To fix it:"
echo "========================================"
echo "npm install @graphql-codegen/typed-document-node@6.0.2"
echo "npm run codegen"
echo "npm run build  # ✅ Should work"
