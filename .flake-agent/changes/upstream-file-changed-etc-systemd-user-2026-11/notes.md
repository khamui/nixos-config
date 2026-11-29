# upstream-file-changed-etc-systemd-user-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/user
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/blueman-applet.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/blueman-applet.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Applet
-ExecStart=/nix/store/1n198g5gcci1lj4q43l77dl4fw77igl8-blueman-2.4.6/bin/blueman-applet
+ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/bin/blueman-applet
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/blueman-manager.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/blueman-manager.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Manager
-ExecStart=/nix/store/1n198g5gcci1lj4q43l77dl4fw77igl8-blueman-2.4.6/bin/blueman-manager
+ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/bin/blueman-manager
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/colord-session.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/colord-session.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorHelper
-ExecStart=/nix/store/wc8cczpys144zgn77wzjfq941pslpc07-colord-1.4.8/libexec/colord-session
+ExecStart=/nix/store/bf9vwkaydj379rbqmvshffbc0ndv0dpz-colord-1.4.8/libexec/colord-session
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-broker.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-broker.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 [Service]
 Type=notify-reload
 Sockets=dbus.socket
-ExecStart=/nix/store/rwz55v8jizyd77jcawyjysn259lz7s7s-dbus-broker-37/bin/dbus-broker-launch --scope user
+ExecStart=/nix/store/j2z1glsqq0nb19hqlf50j36b3ndzq1zj-dbus-broker-37/bin/dbus-broker-launch --scope user
 Slice=session.slice
 
 [Install]
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-broker.service.d/overrides.conf /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-broker.service.d/overrides.conf
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,8 +1,8 @@
 [Unit]
-X-Restart-Triggers=/nix/store/6idcyyqm33i7qr7l9y0aszgqsbijpvf8-X-Restart-Triggers-dbus-broker
+X-Restart-Triggers=/nix/store/zc9sd62gb2abyxlwlw3pibycadq0bpf9-X-Restart-Triggers-dbus-broker
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-ReloadIfChanged=true
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.bluez.obex.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.bluez.obex.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.bluez.obex.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.bluez.obex.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez.obex
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/obexd
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/obexd
 
 [Install]
 Alias=dbus-org.bluez.obex.service
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.import1.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.import1.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.import1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.import1.service	1970-01-01 01:00:01.000000000 +0100
@@ -14,7 +14,7 @@
 
 [Service]
 Type=notify
-ExecStart=/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/lib/systemd/systemd-importd --user
+ExecStart=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib/systemd/systemd-importd --user
 BusName=org.freedesktop.import1
 KillMode=mixed
 NoNewPrivileges=yes
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.machine1.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.machine1.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.machine1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.machine1.service	1970-01-01 01:00:01.000000000 +0100
@@ -16,7 +16,7 @@
 
 [Service]
 BusName=org.freedesktop.machine1
-ExecStart=/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/lib/systemd/systemd-machined --user
+ExecStart=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib/systemd/systemd-machined --user
 LockPersonality=yes
 MemoryDenyWriteExecute=yes
 NoNewPrivileges=yes
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.portable1.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.portable1.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus-org.freedesktop.portable1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus-org.freedesktop.portable1.service	1970-01-01 01:00:01.000000000 +0100
@@ -13,7 +13,7 @@
 Documentation=man:org.freedesktop.portable1(5)
 
 [Service]
-ExecStart=/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/lib/systemd/systemd-portabled --user
+ExecStart=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib/systemd/systemd-portabled --user
 BusName=org.freedesktop.portable1
 MemoryDenyWriteExecute=yes
 NoNewPrivileges=yes
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 [Service]
 Type=notify-reload
 Sockets=dbus.socket
-ExecStart=/nix/store/rwz55v8jizyd77jcawyjysn259lz7s7s-dbus-broker-37/bin/dbus-broker-launch --scope user
+ExecStart=/nix/store/j2z1glsqq0nb19hqlf50j36b3ndzq1zj-dbus-broker-37/bin/dbus-broker-launch --scope user
 Slice=session.slice
 
 [Install]
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.service.d/overrides.conf /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.service.d/overrides.conf
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,7 +1,7 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-ReloadIfChanged=true
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.socket /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.socket
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dbus.socket	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dbus.socket	1970-01-01 01:00:01.000000000 +0100
@@ -3,4 +3,4 @@
 
 [Socket]
 ListenStream=%t/bus
-ExecStartPost=-/nix/store/xj7bg66n0xqgk79jy1z5vnjscinf680j-systemd-minimal-262/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus
+ExecStartPost=-/nix/store/7s49mw0qbpzr566a8msbffi40fh8w5qc-systemd-minimal-262.2/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dconf.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dconf.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/dconf.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/dconf.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,6 +3,6 @@
 Documentation=man:dconf-service(1)
 
 [Service]
-ExecStart=/nix/store/v1jy8ggciqlyv5j297jhr9ybsv5fj5k9-dconf-51.0-lib/libexec/dconf-service
+ExecStart=/nix/store/kibqm8qcdcxx8lwpd61szq8yaag4pd65-dconf-51.0-lib/libexec/dconf-service
 Type=dbus
 BusName=ca.desrt.dconf
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/default.target.wants/gcr-ssh-agent.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/default.target.wants/gcr-ssh-agent.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/default.target.wants/gcr-ssh-agent.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/default.target.wants/gcr-ssh-agent.service	1970-01-01 01:00:01.000000000 +0100
@@ -7,7 +7,7 @@
 Type=simple
 StandardError=journal
 Environment=SSH_AUTH_SOCK=%t/gcr/ssh
-ExecStart=/nix/store/p8lz8sr5gvqsy67vzzq5zr41ayf0xsxp-gcr-4.4.1/libexec/gcr-ssh-agent --base-dir %t/gcr
+ExecStart=/nix/store/25lbdq34l9jw0vhdyzga3jns33dim1d8-gcr-4.4.1/libexec/gcr-ssh-agent --base-dir %t/gcr
 Restart=on-failure
 
 [Install]
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/default.target.wants/nixos-activation.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/default.target.wants/nixos-activation.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/default.target.wants/nixos-activation.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/default.target.wants/nixos-activation.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,11 +3,11 @@
 Description=Run user-specific NixOS activation
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
-ExecStart=/nix/store/zqpr1ng3aivl4aq15sml78kpcn4kzxww-unit-script-nixos-activation-start/bin/nixos-activation-start 
+ExecStart=/nix/store/w1yvsi3h07v3b6c6n934hipdjdqgyk75-unit-script-nixos-activation-start/bin/nixos-activation-start 
 RemainAfterExit=true
 Type=oneshot
 
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/filter-chain.service /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/filter-chain.service
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/filter-chain.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/filter-chain.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,7 +12,7 @@
 SystemCallArchitectures=native
 SystemCallFilter=@system-service
 Type=simple
-ExecStart=/nix/store/pygxxs9lvg40d8514z3ansm2y078n48c-pipewire-1.6.11/bin/pipewire -c filter-chain.conf
+ExecStart=/nix/store/qldfad58fzh5k560r4fql9x1iqcynzav-pipewire-1.6.11/bin/pipewire -c filter-chain.conf
 Restart=on-failure
 Slice=session.slice
 
diff -ru /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/filter-chain.service.d/overrides.conf /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/filter-chain.service.d/overrides.conf
--- /nix/store/zrfjhalv7zgnjghd231vyqw4cb7v4ry9-user-units/filter-chain.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8m4qs9bcv7w0xnv8302q984bz0ld3vy-user-units/filter-chain.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,8 +1,8 @@
 [Unit]
 
 [Service]
-Environment="LADSPA_PATH=/nix/store/lz6jsj4zhxrz2f28i38gwjh3b15m168p-pipewire-ladspa-plugins/lib/ladspa"
… 523 more lines
```
