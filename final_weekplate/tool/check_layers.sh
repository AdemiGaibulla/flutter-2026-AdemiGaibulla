
#!/bin/bash

echo "Checking project architecture..."

ERRORS=0

# Check that features do not import other features' data layers.
if grep -R -n "features/.*/data/" lib/features \
  --include="*.dart"; then
  echo "ERROR: Feature-to-feature data imports found."
  ERRORS=1
fi

# Check that presentation does not import data directly.
if grep -R -n "data/" lib/features/*/presentation \
  --include="*.dart"; then
  echo "ERROR: Presentation imports data directly."
  ERRORS=1
fi

# Check for print() in production code.
if grep -R -n "print(" lib \
  --include="*.dart"; then
  echo "ERROR: print() found in lib."
  ERRORS=1
fi

if [ "$ERRORS" -eq 0 ]; then
  echo "Architecture check passed."
else
  echo "Architecture check failed."
  exit 1
fi
