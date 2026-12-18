# [Grok Build](https://grok.com/product/build)

1. Install the editor with [`install.sh`](install.sh) (as root) and the CLI with [`cli/install.sh`](cli/install.sh); [`cli/README.md`](cli/README.md) describes the CLI
2. Then copy [`cursor-sandbox.apparmor`](cursor-sandbox.apparmor) to `/etc/apparmor.d/cursor-sandbox` and apply it with `sudo apparmor_parser -r /etc/apparmor.d/cursor-sandbox`. The remote-server and CLI profiles attach to paths under `/home/*/`, so any local user can place a binary there that may then create user namespaces.
3. You may want to install bubblewrap with `sudo apt-get install bubblewrap`. If AppArmor blocks `bwrap` (check whether `bwrap --ro-bind / / bash` gives you a shell; if not, AppArmor blocks `bwrap`), you may set `kernel.apparmor_restrict_unprivileged_userns=0` in `/etc/sysctl.d/60-bwrap.conf` and apply it with `sudo sysctl --system`; this has security implications, though.
