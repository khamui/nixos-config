# upstream-file-changed-etc-systemd-system-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/system
Run: agent/update-2026-12-20 (2026-12-20), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/accounts-daemon.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/accounts-daemon.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/accounts-daemon.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/accounts-daemon.service	1970-01-01 01:00:01.000000000 +0100
@@ -14,7 +14,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.Accounts
-ExecStart=/nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/libexec/accounts-daemon
+ExecStart=/nix/store/n5nrj15s56bhbjm55hn4k9qmwc9a41fp-accountsservice-26.27.3/libexec/accounts-daemon
 Environment=GVFS_DISABLE_FUSE=1
 Environment=GIO_USE_VFS=local
 Environment=GVFS_REMOTE_VOLUME_MONITOR_IGNORE=1
@@ -61,8 +61,8 @@
   -/var/log/tallylog \
   -/var/mail/
 ReadOnlyPaths=\
-  /nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/share/accountsservice/interfaces/ \
-  /nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/share/dbus-1/interfaces/ \
+  /nix/store/n5nrj15s56bhbjm55hn4k9qmwc9a41fp-accountsservice-26.27.3/share/accountsservice/interfaces/ \
+  /nix/store/n5nrj15s56bhbjm55hn4k9qmwc9a41fp-accountsservice-26.27.3/share/dbus-1/interfaces/ \
   /var/log/wtmp \
   /run/systemd/seats/
 
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/accounts-daemon.service.d/overrides.conf /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/accounts-daemon.service.d/overrides.conf
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,11 +1,11 @@
 [Unit]
 
 [Service]
-Environment="LD_LIBRARY_PATH=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib"
-Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/1azrw6m598xdhcsv8k84f8gwpk0qkhqn-system-path/share"
+Environment="LD_LIBRARY_PATH=/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/lib"
+Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
+Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
+Environment="XDG_DATA_DIRS=/nix/store/vkj1v83ygd4ymacljngnnavgas0wha75-system-path/share"
 
 [Install]
 WantedBy=graphical.target
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/blk-availability.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/blk-availability.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/blk-availability.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/blk-availability.service	1970-01-01 01:00:01.000000000 +0100
@@ -7,8 +7,8 @@
 
 [Service]
 Type=oneshot
-ExecStart=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/true
-ExecStop=/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/blkdeactivate -u -l wholevg -m disablequeueing -r wait
+ExecStart=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin/true
+ExecStop=/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/blkdeactivate -u -l wholevg -m disablequeueing -r wait
 RemainAfterExit=yes
 
 [Install]
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/blueman-mechanism.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/blueman-mechanism.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 Type=dbus
 KillMode=process
 BusName=org.blueman.Mechanism
-ExecStart=/nix/store/hgjf59ydckgakmds29gryl4si2lln44q-blueman-2.4.6/libexec/blueman-mechanism
+ExecStart=/nix/store/qqvzmxjw37rq7vx3nany01fqx33i3mka-blueman-2.4.6/libexec/blueman-mechanism
 
 [Install]
 WantedBy=multi-user.target
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth-logger.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth-logger.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth-logger.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth-logger.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 
 [Service]
 Type=simple
-ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/btmon-logger -p -b /var/log/bluetooth/hci.log
+ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/btmon-logger -p -b /var/log/bluetooth/hci.log
 NotifyAccess=main
 CapabilityBoundingSet=CAP_NET_RAW
 LimitNPROC=1
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth-mesh.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth-mesh.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth-mesh.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth-mesh.service	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez.mesh
-ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetooth-meshd
+ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/bluetooth-meshd
 NotifyAccess=main
 LimitNPROC=1
 ProtectHome=true
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez
-ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd
+ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/bluetoothd
 NotifyAccess=main
 #WatchdogSec=10
 #Restart=on-failure
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.service.d/overrides.conf /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.service.d/overrides.conf
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,14 +1,14 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
+Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
 CapabilityBoundingSet=CAP_NET_BIND_SERVICE
 ConfigurationDirectoryMode=0755
 ExecStart=
-ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd "-f" "/etc/bluetooth/main.conf"
+ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/bluetoothd "-f" "/etc/bluetooth/main.conf"
 LockPersonality=true
 MemoryDenyWriteExecute=true
 NoNewPrivileges=true
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.target.wants/bluetooth.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.target.wants/bluetooth.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/bluetooth.target.wants/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/bluetooth.target.wants/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez
-ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd
+ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/bluetoothd
 NotifyAccess=main
 #WatchdogSec=10
 #Restart=on-failure
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/capsule@.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/capsule@.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/capsule@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/capsule@.service	1970-01-01 01:00:01.000000000 +0100
@@ -16,7 +16,7 @@
 User=c-%i
 DynamicUser=yes
 Type=notify-reload
-ExecStart=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib/systemd/systemd --user --unit=capsule@%i.target
+ExecStart=/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/lib/systemd/systemd --user --unit=capsule@%i.target
 Environment=HOME=/var/lib/capsules/%i
 Environment=XDG_RUNTIME_DIR=/run/capsules/%i
 StateDirectory=capsules/%i
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/colord.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/colord.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorManager
-ExecStart=/nix/store/4wcpls5pgkqxpdn397npbpbfayv2m7aj-colord-1.4.8/libexec/colord
+ExecStart=/nix/store/ccld4j3g3lf216k1qs1ddd7r5jpb4kyn-colord-1.4.8/libexec/colord
 User=colord
 PrivateTmp=yes
 ProtectSystem=strict
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/configure-printer@.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/configure-printer@.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 After=cups.socket
 
 [Service]
-ExecStart=/nix/store/va5s9rs8f45dri9pmwf9ni9p7sdx5val-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
+ExecStart=/nix/store/dvxhjqhv4ib30gj2s4igygjncjvh6hl6-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/container-getty@.service.d/overrides.conf /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/container-getty@.service.d/overrides.conf
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/container-getty@.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/container-getty@.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,9 +1,9 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
+Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
 ExecStart=
-ExecStart=/nix/store/2ifqxac9bqngg0i6xvg5cd6817imi0q5-util-linux-2.42.4-bin/bin/agetty --login-program /nix/store/h698g86hg4agbiacgil0x9ahm8rdmy8p-shadow-4.20.3/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud pts/%I 115200,38400,9600 $TERM
+ExecStart=/nix/store/6ip5xrzh2ssp9l3fzbq5s6186kbsijgb-util-linux-2.42.4-bin/bin/agetty --login-program /nix/store/75bym4rklxxd7qs09xpdb83sswhx2waw-shadow-4.20.4/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud pts/%I 115200,38400,9600 $TERM
diff -ru /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/cups-lpd@.service /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/cups-lpd@.service
--- /nix/store/zj18yyf083kvxh7j0w5mfzp03kiinzzz-system-units/cups-lpd@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/b8isvka3giz6h2p1p84c5q5bqhv5akxr-system-units/cups-lpd@.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 Documentation=man:cups-lpd(8)
 
 [Service]
-ExecStart=-/nix/store/1qbfpjsv6cllhsn80ix65s4xh71icvzj-cups-2.4.20/lib/cups/daemon/cups-lpd
+ExecStart=-/nix/store/qyr490md037kr0r7hgi3jmk8l8v898dh-cups-2.4.20/lib/cups/daemon/cups-lpd
 StandardInput=socket
 User=nobody
… 2965 more lines
```
