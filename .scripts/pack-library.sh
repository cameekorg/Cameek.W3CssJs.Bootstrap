#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../Cameek.W3CssJs.Bootstrap"
dotnet pack Cameek.W3CssJs.Bootstrap.csproj --configuration "${CONFIGURATION:-Release}" \
  -p:GeneratePackageOnBuild=false --output ../artifacts/nuget
