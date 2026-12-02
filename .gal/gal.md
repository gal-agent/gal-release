# gal-release

Release-only repo: no source code here. GitHub repo `gal-agent/gal-release` (older `ai-agent-home/gal-release` is obsolete).

## Layout
- `README.md` / `README_CN.md` — landing pages, bilingual. Brand: "GAL — General Agent Loop & Executor".
  Both must stay in sync: same sections, same order, one item per table row.
  First-screen rule: a "download one file" table (name, direct link, the one command) comes before
  any screenshot, because the visitor arrives not knowing which of the 9 assets is his. Those links
  use `https://github.com/gal-agent/gal-release/releases/latest/download/<asset>`, which keeps
  working only while the 8 asset names stay stable.
- `image/gal-cli.png` — hero image used by both READMEs. `image/desktop.png` — GUI screenshot.
  `image/feishu.png` — group QR code.
- `scripts/` — per-version release helper scripts (untracked historically).
- `checksums.txt` — generated per release, not committed.

## Release procedure (per version vX.Y.Z)
1. Artifacts are built in the *source* repo `/work/dev/go/src/gal/dist/`, not here.
2. Verify all 8 archives exist and embed `vX.Y.Z` (Linux CLI: `gal --version`; others: `strings`).
   macOS GUI zips: `strings */GAL.app/Contents/MacOS/galw | grep 'vX\.Y\.Z'`.
3. Upload exactly 9 assets: 4 `gal-*` CLI + 4 `galw-*` GUI archives + `checksums.txt` (sha256 of the 8 archives). Never upload source.
4. Bilingual release notes; query the tag first — if the release exists, do not overwrite without confirmation.

## Gotchas
- Since v1.7.6 the `persona` mechanic is replaced by per-agent `focus` (inline focus + built-in stance library); release notes should use "focus", not "persona".
- Git remote in this checkout may point at the obsolete `ai-agent-home/gal-release`; correct origin is `gal-agent/gal-release`.
- Proxy `http://10.255.243.177:3128` works intermittently; direct GitHub API is an acceptable fallback.
- GitHub asset names are unique per release; re-uploading an existing name fails with `Validation Failed`.
- `GET /releases/{id}/assets?name=X` does NOT filter server-side: it returns the full asset list, so a "does this name exist" check must compare names client-side. A naive `len(list) != 0` marks every asset as present after the first upload and silently skips the rest (hit in v1.9.10).
- Asset responses carry `digest: sha256:...`, so upload integrity is checkable without re-downloading; `.syso`/`SHA256SUMS` in `dist/` are the local source of truth.
- Repo *settings* — About description, topics, Discussions, social preview — answer the release token with `Resource not accessible by personal access token`: it carries contents write only, enough to push and to publish releases, not to patch the repository. Those stay a manual web-UI step for the owner, so a doc change that leans on one (the Discussions link in `## Feedback`) is not verifiable from here.
- `releases/latest/download/<asset>` answers 206 to a range request once that release holds the asset, so every direct link in the READMEs can be checked with `curl -r 0-0 <url>` before pushing.
