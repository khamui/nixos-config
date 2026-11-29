# upstream-file-changed-etc-systemd-system-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/system
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/accounts-daemon.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/accounts-daemon.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/accounts-daemon.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/accounts-daemon.service	1970-01-01 01:00:01.000000000 +0100
@@ -14,7 +14,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.Accounts
-ExecStart=/nix/store/m9zbrzxzpl7azxzlkb4p1341rn1fsqdn-accountsservice-26.27.3/libexec/accounts-daemon
+ExecStart=/nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/libexec/accounts-daemon
 Environment=GVFS_DISABLE_FUSE=1
 Environment=GIO_USE_VFS=local
 Environment=GVFS_REMOTE_VOLUME_MONITOR_IGNORE=1
@@ -61,8 +61,8 @@
   -/var/log/tallylog \
   -/var/mail/
 ReadOnlyPaths=\
-  /nix/store/m9zbrzxzpl7azxzlkb4p1341rn1fsqdn-accountsservice-26.27.3/share/accountsservice/interfaces/ \
-  /nix/store/m9zbrzxzpl7azxzlkb4p1341rn1fsqdn-accountsservice-26.27.3/share/dbus-1/interfaces/ \
+  /nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/share/accountsservice/interfaces/ \
+  /nix/store/0nn04py8qy36bx63prdk4bjrks3m84l5-accountsservice-26.27.3/share/dbus-1/interfaces/ \
   /var/log/wtmp \
   /run/systemd/seats/
 
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/accounts-daemon.service.d/overrides.conf /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/accounts-daemon.service.d/overrides.conf
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,11 +1,11 @@
 [Unit]
 
 [Service]
-Environment="LD_LIBRARY_PATH=/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/lib"
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/lqr7269gmyr031b40msv70n9gfq5i6zh-system-path/share"
+Environment="LD_LIBRARY_PATH=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
+Environment="XDG_DATA_DIRS=/nix/store/h4fnbnwlh2bw0j0c8iihv8pyz31hay47-system-path/share"
 
 [Install]
 WantedBy=graphical.target
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/blk-availability.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/blk-availability.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/blk-availability.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/blk-availability.service	1970-01-01 01:00:01.000000000 +0100
@@ -7,8 +7,8 @@
 
 [Service]
 Type=oneshot
-ExecStart=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/true
-ExecStop=/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/blkdeactivate -u -l wholevg -m disablequeueing -r wait
+ExecStart=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin/true
+ExecStop=/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/blkdeactivate -u -l wholevg -m disablequeueing -r wait
 RemainAfterExit=yes
 
 [Install]
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/blueman-mechanism.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/blueman-mechanism.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 Type=dbus
 KillMode=process
 BusName=org.blueman.Mechanism
-ExecStart=/nix/store/1n198g5gcci1lj4q43l77dl4fw77igl8-blueman-2.4.6/libexec/blueman-mechanism
+ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/libexec/blueman-mechanism
 
 [Install]
 WantedBy=multi-user.target
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth-logger.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth-logger.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth-logger.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth-logger.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 
 [Service]
 Type=simple
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/btmon-logger -p -b /var/log/bluetooth/hci.log
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/btmon-logger -p -b /var/log/bluetooth/hci.log
 NotifyAccess=main
 CapabilityBoundingSet=CAP_NET_RAW
 LimitNPROC=1
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth-mesh.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth-mesh.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth-mesh.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth-mesh.service	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez.mesh
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/bluetooth-meshd
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetooth-meshd
 NotifyAccess=main
 LimitNPROC=1
 ProtectHome=true
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/bluetoothd
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd
 NotifyAccess=main
 #WatchdogSec=10
 #Restart=on-failure
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.service.d/overrides.conf /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.service.d/overrides.conf
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,14 +1,14 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
 CapabilityBoundingSet=CAP_NET_BIND_SERVICE
 ConfigurationDirectoryMode=0755
 ExecStart=
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/bluetoothd "-f" "/etc/bluetooth/main.conf"
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd "-f" "/etc/bluetooth/main.conf"
 LockPersonality=true
 MemoryDenyWriteExecute=true
 NoNewPrivileges=true
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.target.wants/bluetooth.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.target.wants/bluetooth.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/bluetooth.target.wants/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/bluetooth.target.wants/bluetooth.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez
-ExecStart=/nix/store/36cw11x8xsy0yzwjbi3d1ka2172ay1rh-bluez-5.87/libexec/bluetooth/bluetoothd
+ExecStart=/nix/store/px744qb7hdr3fijdxi199093z0igcqsm-bluez-5.87/libexec/bluetooth/bluetoothd
 NotifyAccess=main
 #WatchdogSec=10
 #Restart=on-failure
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/capsule@.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/capsule@.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/capsule@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/capsule@.service	1970-01-01 01:00:01.000000000 +0100
@@ -16,7 +16,7 @@
 User=c-%i
 DynamicUser=yes
 Type=notify-reload
-ExecStart=/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/lib/systemd/systemd --user --unit=capsule@%i.target
+ExecStart=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib/systemd/systemd --user --unit=capsule@%i.target
 Environment=HOME=/var/lib/capsules/%i
 Environment=XDG_RUNTIME_DIR=/run/capsules/%i
 StateDirectory=capsules/%i
@@ -35,3 +35,5 @@
 KeyringMode=inherit
 OOMScoreAdjust=100
 MemoryPressureWatch=skip
+CPUPressureWatch=skip
+IOPressureWatch=skip
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/colord.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/colord.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorManager
-ExecStart=/nix/store/wc8cczpys144zgn77wzjfq941pslpc07-colord-1.4.8/libexec/colord
+ExecStart=/nix/store/bf9vwkaydj379rbqmvshffbc0ndv0dpz-colord-1.4.8/libexec/colord
 User=colord
 PrivateTmp=yes
 ProtectSystem=strict
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/configure-printer@.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/configure-printer@.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 After=cups.socket
 
 [Service]
-ExecStart=/nix/store/xlw815rz9vijhf7syl70p0q7pdwkvp7i-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
+ExecStart=/nix/store/ddby3fzgs246vria97qsid16qr8lnzf3-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/container-getty@.service.d/overrides.conf /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/container-getty@.service.d/overrides.conf
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/container-getty@.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/container-getty@.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,9 +1,9 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/fj66712b049n91vpzbk0rql33i1c4d8x-glibc-locales-2.44-57/lib/locale/locale-archive"
-Environment="PATH=/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/sbin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/sbin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/sbin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/sbin:/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/sbin"
-Environment="TZDIR=/nix/store/s92hlmg73b3zlw38dfgm13v9cah2bm80-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
+Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
 ExecStart=
-ExecStart=/nix/store/8x4c8zah3fbnyckaic4sskjbw7d2y98n-util-linux-2.42.4-bin/bin/agetty --login-program /nix/store/7jik7skaxj1m75kjryzzybk7s9g23g5h-shadow-4.20.3/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud pts/%I 115200,38400,9600 $TERM
+ExecStart=/nix/store/2ifqxac9bqngg0i6xvg5cd6817imi0q5-util-linux-2.42.4-bin/bin/agetty --login-program /nix/store/h698g86hg4agbiacgil0x9ahm8rdmy8p-shadow-4.20.3/bin/login --issue-file /etc/issue:/etc/issue.d:/run/issue:/run/issue.d --noclear --keep-baud pts/%I 115200,38400,9600 $TERM
diff -ru /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/cups-lpd@.service /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/cups-lpd@.service
--- /nix/store/9r6ld023vmk0sxfsccb07cp1sh0n47dj-system-units/cups-lpd@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/aarpa8qhzvsw0a2jk7423ddjspijrpd7-system-units/cups-lpd@.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 Documentation=man:cups-lpd(8)
… 3004 more lines
```
