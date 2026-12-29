#!/usr/bin/env bash
# Gets the validator from the repository of the app, at a commit that this
# repository names. The app uses the same code when it opens a file.
set -euo pipefail
cd "$(dirname "$0")/.."
commit=$(cat .kabinett-commit)
[[ $commit =~ ^[0-9a-f]{40}$ ]]
app=$RUNNER_TEMP/kabinett
git init -q "$app"
git -C "$app" fetch -q --depth 1 https://github.com/Stiven-Gjekaj/Kabinett.git "$commit"
git -C "$app" checkout -q FETCH_HEAD
(cd "$app/packages/core" && dart pub get --enforce-lockfile)
cat > "$RUNNER_TEMP/validator" <<RUN
#!/usr/bin/env bash
exec dart "$app/packages/core/bin/kabinett_check.dart" "\$@"
RUN
chmod +x "$RUNNER_TEMP/validator"
echo "VALIDATOR=$RUNNER_TEMP/validator" >> "$GITHUB_ENV"
echo "BUILT_IN=$app/app/assets/types" >> "$GITHUB_ENV"
