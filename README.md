# MadnessEngineering Scoop bucket

[Scoop](https://scoop.sh) manifests for Madness Engineering apps on Windows.
It's the Windows counterpart of our
[Homebrew tap](https://github.com/MadnessEngineering/homebrew-tap).

```powershell
scoop bucket add madness https://github.com/MadnessEngineering/scoop-bucket
scoop install madness/tinker
```

| App | What | Platform |
|---|---|---|
| `tinker` | [Tinker](https://github.com/MadnessEngineering/Tinker), the browser agents drive | Windows 10/11 x64 |

Scoop puts `tinker` on your PATH and adds **Tinker** to the Start menu
(Scoop Apps folder). Update with `scoop update; scoop update tinker`.

Settings, session and screenshots live in `%USERPROFILE%\.tinker` and are
kept across updates. WebView2's own profile (cookies, sign-ins) lives in
`tinker.exe.WebView2` beside the exe, so the manifest persists that folder
too.

## Bumping a manifest

After a Tinker release is published:

```sh
scripts/bump-tinker.sh 0.2.4   # downloads the zip, writes version, url, hash
git commit -am "tinker 0.2.4" && git push
```
