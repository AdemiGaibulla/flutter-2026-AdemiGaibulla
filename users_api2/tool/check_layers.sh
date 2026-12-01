#!/bin/bash

echo "Checking architecture layers..."

echo "1. Checking HTTP imports..."
grep -rn "package:http" lib/ | grep -v -e "core/api" -e "_repository.dart" -e "main.dart"

echo "2. Checking Flutter Material imports..."
grep -rn "package:flutter/material" lib/ | grep -e "_model.dart" -e "_repository.dart" -e "core/api"

echo "Done"
