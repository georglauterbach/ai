# [Grok Build](https://grok.com/product/build)

> [!NOTE]
>
> Grok Build was called Cursor before. The GUI still uses the directory `~/.cursor`, and its Debian package is still called `cursor`.

## Sandbox

If AppArmor blocks the sandbox, copy [`cursor-sandbox.apparmor`](cursor-sandbox.apparmor) to `/etc/apparmor.d/cursor-sandbox` and apply it with `sudo apparmor_parser -r /etc/apparmor.d/cursor-sandbox`.

> [!WARNING]
>
> The remote-server and CLI profiles attach to paths under `/home/*/`, so any local user can place a binary there that may then create user namespaces.
