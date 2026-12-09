# homebrew-mend

Homebrew tap for [mend](https://github.com/8bury/mend), a local-only english spelling and grammar checker.

```sh
brew install --cask 8bury/mend/mend
```

always use the full name `8bury/mend/mend`. homebrew's official repo already has an unrelated cask called `mend` (a security scanner from mend.io), and a plain `brew install --cask mend` installs that one instead.

this installs `Mend.app` into `/Applications` and the `mend` cli into your PATH. apple silicon and macOS 15 or newer only.

mend is not notarized by apple, so the cask removes the macOS quarantine flag from `Mend.app` after installing. without that, macOS can run the app from a temporary copy and the Accessibility permission never shows up.
