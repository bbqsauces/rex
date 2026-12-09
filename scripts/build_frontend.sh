#!/usr/bin/env bash

# exits if something fails
set -e

echo "building app"

# moving to the app dir (where everything is)
cd app

# clean installing dependencies
echo "installing node dependencies"
npm ci

# creating the production-ready bundle
echo "building app bundle" 
npm run build