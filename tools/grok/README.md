# [Grok Build](https://grok.com/product/build)

1. Install what you need with [`install.sh`](install.sh)
2. Then copy [`cursor-sandbox.apparmor`](cursor-sandbox.apparmor) to `/etc/apparmor.d/cursor-sandbox` and apply it with `sudo apparmor_parser -r /etc/apparmor.d/cursor-sandbox`
3. You may want to install bubblewrap with `sudo apt-get install bubblewrap`. If AppArmor blocks `bwrap` (check whether `bwrap --ro-bind / / bash` gives you a shell; if not, AppArmor blocks `bwrap`), you may set `kernel.apparmor_restrict_unprivileged_userns=0` in `/etc/sysctl.d/bwrap`; this has security implications, though.
