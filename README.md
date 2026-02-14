# codex-profile

CLI to switch between Codex config/auth profiles.

It manages these files in your Codex home (`$CODEX_HOME`, `~/.config/codex`, or `~/.codex`):

- `config.toml`
- `auth.json`

Profiles are stored as sibling files with a suffix:

- `config.toml.<profile>`
- `auth.json.<profile>`

## Install

### npm

```bash
npm i -g codex-profile
```

### Homebrew

```bash
brew tap REPO_OWNER/codex-profile
brew install codex-profile
```

## Usage

```bash
codex-profile show
codex-profile save openai
codex-profile switch openai
codex-profile switch bk
```

`switch` creates a timestamped backup in `profile_backups/<timestamp>/` by default.

## Release to npm

1. Update `version` in `package.json`.
2. Commit + tag:
   ```bash
   git tag v0.1.0
   git push origin main --tags
   ```
3. Publish:
   ```bash
   npm login
   npm publish --access public
   ```

## Release to Homebrew

1. Create tap repo named `homebrew-codex-profile` under your GitHub account.
2. Copy `Formula/codex-profile.rb` into that tap repo at `Formula/codex-profile.rb`.
3. Replace placeholders:
   - `REPO_OWNER`
   - `REPO_VERSION`
   - `REPO_SHA256`
4. Compute tarball sha256:
   ```bash
   curl -L https://github.com/REPO_OWNER/codex-profile/archive/refs/tags/vREPO_VERSION.tar.gz | shasum -a 256
   ```
5. Commit formula change in the tap repo.

## Local dev

```bash
./bin/codex-profile --help
./bin/codex-profile show
```
