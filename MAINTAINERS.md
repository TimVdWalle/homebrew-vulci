<!-- Phase: Phase 15B CLI, distribution, and quality hardening -->

# Homebrew Tap Maintainer Notes

This repository is updated automatically. You should not normally edit
`Formula/vulci.rb` by hand.

Choose the guide that matches what you are doing:

- `HELP-RELEASE` — To publish a normal Vulci release, use
  [How to release Vulci to Homebrew](https://github.com/TimVdWalle/vulci-language/blob/main/.github/RELEASING.md).
- `HELP-CONNECTION` — If `Update Homebrew tap` failed, the token expired, or the
  connection must be recreated, use the
  [Homebrew repository connection and token guide](https://github.com/TimVdWalle/vulci-language/blob/main/.github/HOMEBREW_CONNECTION.md).

The token is stored as the `HOMEBREW_TAP_TOKEN` Actions secret in the
`vulci-language` repository. Never commit the token value here.

The first known-working generated formula was version `0.15.0`, written by
release workflow run `31837930990` as tap commit `03c4c42`.
