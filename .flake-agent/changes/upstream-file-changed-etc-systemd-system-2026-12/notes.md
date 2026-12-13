# upstream-file-changed-etc-systemd-system-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/system
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/accounts-daemon.service.d/overrides.conf /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/accounts-daemon.service.d/overrides.conf
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/aazcrd2v4i7q18q7107n90mj6ap7yl8l-system-path/share"
+Environment="XDG_DATA_DIRS=/nix/store/1azrw6m598xdhcsv8k84f8gwpk0qkhqn-system-path/share"
 
 [Install]
 WantedBy=graphical.target
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/blueman-mechanism.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/blueman-mechanism.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/blueman-mechanism.service	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 Type=dbus
 KillMode=process
 BusName=org.blueman.Mechanism
-ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/libexec/blueman-mechanism
+ExecStart=/nix/store/hgjf59ydckgakmds29gryl4si2lln44q-blueman-2.4.6/libexec/blueman-mechanism
 
 [Install]
 WantedBy=multi-user.target
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/colord.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/colord.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorManager
-ExecStart=/nix/store/dzhrcw02xs7qsbczg9g3l8sw1pp013wa-colord-1.4.8/libexec/colord
+ExecStart=/nix/store/4wcpls5pgkqxpdn397npbpbfayv2m7aj-colord-1.4.8/libexec/colord
 User=colord
 PrivateTmp=yes
 ProtectSystem=strict
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/configure-printer@.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/configure-printer@.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 After=cups.socket
 
 [Service]
-ExecStart=/nix/store/qa8hahzl3ci93cph0zq1r0ypallv7w5i-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
+ExecStart=/nix/store/va5s9rs8f45dri9pmwf9ni9p7sdx5val-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/cups.service.d/overrides.conf /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/cups.service.d/overrides.conf
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/cups.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/cups.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -7,5 +7,5 @@
 Environment="PATH=/nix/store/1qbfpjsv6cllhsn80ix65s4xh71icvzj-cups-2.4.20/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/1qbfpjsv6cllhsn80ix65s4xh71icvzj-cups-2.4.20/sbin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 ExecStartPost=/nix/store/jb8kxa1pydzbkxkcpjz4lmhfxswwqq44-unit-script-cups-post-start/bin/cups-post-start
-ExecStartPre=/nix/store/bh84rjhw04ri0yi0z1f4ymq52idd8yqc-unit-script-cups-pre-start/bin/cups-pre-start
+ExecStartPre=/nix/store/wwk3ya1aj806i4gnw80c5mdvq214ww80-unit-script-cups-pre-start/bin/cups-pre-start
 PrivateTmp=true
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/dbus-broker.service.d/overrides.conf /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/dbus-broker.service.d/overrides.conf
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 [Unit]
 RequiresMountsFor=/tmp
-X-Restart-Triggers=/nix/store/h68bcfrdavg7j6yndqg1gwbdxahwyk8m-X-Restart-Triggers-dbus-broker
+X-Restart-Triggers=/nix/store/npj9301ns2ihfg2lqn2d4ga0wh6cf35f-X-Restart-Triggers-dbus-broker
 
 [Service]
 Environment="LD_LIBRARY_PATH=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib"
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/display-manager.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/display-manager.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/display-manager.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/display-manager.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,7 +12,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/a6d59zqzaqiysl8h16dr3j6a278rz3sh-desktops/share/"
+Environment="XDG_DATA_DIRS=/nix/store/jl4pp4r8xvh6vdy05s05k54as0wja9jx-desktops/share/"
 X-RestartIfChanged=false
 BusName=org.freedesktop.DisplayManager
 ExecStart=/nix/store/sx8kbkdr17kirvnx4nkcjzdv2swzs6mm-unit-script-display-manager-start/bin/display-manager-start 
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/fwupd-refresh.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/fwupd-refresh.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/fwupd-refresh.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/fwupd-refresh.service	1970-01-01 01:00:01.000000000 +0100
@@ -23,4 +23,4 @@
 ProtectKernelTunables=true
 ProtectKernelLogs=true
 SuccessExitStatus=2 101
-ExecStart=/nix/store/pf42znmqxz9hknyx1scygapc0vggl622-fwupd-2.1.10/bin/fwupdmgr refresh
+ExecStart=/nix/store/r4mk06rwimw0lq7fglfnxnbw2l2j6ywz-fwupd-2.1.10/bin/fwupdmgr refresh
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/fwupd.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/fwupd.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/fwupd.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/fwupd.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,7 +12,7 @@
 RuntimeDirectory=motd.d
 RuntimeDirectoryPreserve=yes
 BusName=org.freedesktop.fwupd
-ExecStart=/nix/store/pf42znmqxz9hknyx1scygapc0vggl622-fwupd-2.1.10/libexec/fwupd/fwupd
+ExecStart=/nix/store/r4mk06rwimw0lq7fglfnxnbw2l2j6ywz-fwupd-2.1.10/libexec/fwupd/fwupd
 KeyringMode=private
 LockPersonality=yes
 MemoryDenyWriteExecute=yes
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/generate-shutdown-ramfs.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/generate-shutdown-ramfs.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/6l0n26yv27afrj9lxk3i25dckxydfpjj-shutdown-ramfs-contents.json /run/initramfs
+ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/ma5dr8jgvbf15fk2z8frcj7cabd131g6-shutdown-ramfs-contents.json /run/initramfs
 LockPersonality=true
 MemoryDenyWriteExecute=true
 PrivateNetwork=true
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/home-manager-khamui.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/home-manager-khamui.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 Environment="QT_QPA_PLATFORM=offscreen"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-StopIfChanged=false
-ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/3gvmr42hbs0cnzqf6g4yv09gfyks4gdp-home-manager-generation
+ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/ympmw01fa1r8b4m9jgxwynnn9rc70yfg-home-manager-generation
 RemainAfterExit=yes
 SyslogIdentifier=hm-activate-khamui
 TimeoutStartSec=5m
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/multi-user.target.wants/home-manager-khamui.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/multi-user.target.wants/home-manager-khamui.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/multi-user.target.wants/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/multi-user.target.wants/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 Environment="QT_QPA_PLATFORM=offscreen"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-StopIfChanged=false
-ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/3gvmr42hbs0cnzqf6g4yv09gfyks4gdp-home-manager-generation
+ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/ympmw01fa1r8b4m9jgxwynnn9rc70yfg-home-manager-generation
 RemainAfterExit=yes
 SyslogIdentifier=hm-activate-khamui
 TimeoutStartSec=5m
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/multi-user.target.wants/tlp.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/multi-user.target.wants/tlp.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/multi-user.target.wants/tlp.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/multi-user.target.wants/tlp.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,9 +12,9 @@
 [Service]
 Type=oneshot
 RemainAfterExit=yes
-ExecStart=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp init start
-ExecReload=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp start
-ExecStop=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp init stop
+ExecStart=/nix/store/jwfkbx99l9m665bpr6qmxh6sgpm91hy2-tlp-1.10.2/sbin/tlp init start
+ExecReload=/nix/store/jwfkbx99l9m665bpr6qmxh6sgpm91hy2-tlp-1.10.2/sbin/tlp start
+ExecStop=/nix/store/jwfkbx99l9m665bpr6qmxh6sgpm91hy2-tlp-1.10.2/sbin/tlp init stop
 
 # Lockdown
 LockPersonality=yes
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/polkit.service.d/overrides.conf /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/polkit.service.d/overrides.conf
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/polkit.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/polkit.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 [Unit]
 X-Reload-Triggers=/nix/store/yyd1znb2l9cpiv58a8zkhs5cvy6cd1gn-X-Reload-Triggers-polkit
-X-Restart-Triggers=/nix/store/i06p8sg8qr8hk0k1sd1h860qms87n1b3-X-Restart-Triggers-polkit
+X-Restart-Triggers=/nix/store/87y4fas0v5x1smdvhhpcn61rzdm0y6pw-X-Restart-Triggers-polkit
 
 [Service]
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/shutdown.target.wants/generate-shutdown-ramfs.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/shutdown.target.wants/generate-shutdown-ramfs.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/shutdown.target.wants/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/shutdown.target.wants/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/6l0n26yv27afrj9lxk3i25dckxydfpjj-shutdown-ramfs-contents.json /run/initramfs
+ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/ma5dr8jgvbf15fk2z8frcj7cabd131g6-shutdown-ramfs-contents.json /run/initramfs
 LockPersonality=true
 MemoryDenyWriteExecute=true
 PrivateNetwork=true
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/sleep.target.wants/tlp-sleep.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/sleep.target.wants/tlp-sleep.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/sleep.target.wants/tlp-sleep.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/sleep.target.wants/tlp-sleep.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,8 +12,8 @@
 [Service]
 Type=oneshot
 RemainAfterExit=yes
-ExecStart=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp suspend
-ExecStop=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp resume
+ExecStart=/nix/store/jwfkbx99l9m665bpr6qmxh6sgpm91hy2-tlp-1.10.2/sbin/tlp suspend
+ExecStop=/nix/store/jwfkbx99l9m665bpr6qmxh6sgpm91hy2-tlp-1.10.2/sbin/tlp resume
 
 [Install]
 WantedBy=sleep.target
diff -ru /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/sysinit-reactivation.target.requires/systemd-tmpfiles-resetup.service /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/sysinit-reactivation.target.requires/systemd-tmpfiles-resetup.service
--- /nix/store/36ni4znlcqxv6akijwdyw1xzyr1wpbfd-system-units/sysinit-reactivation.target.requires/systemd-tmpfiles-resetup.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/win97gy3yi2hzyff0nppxwgrhkn4cpim-system-units/sysinit-reactivation.target.requires/systemd-tmpfiles-resetup.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 Conflicts=shutdown.target
 DefaultDependencies=false
 Description=Re-setup tmpfiles on a system that is already running.
-X-Restart-Triggers=/nix/store/k1kvq9aa926z40qg99d4gj42c50yb8j6-X-Restart-Triggers-systemd-tmpfiles-resetup
+X-Restart-Triggers=/nix/store/mvqqfspyvm6fjljway1kh8jjz2jldkvi-X-Restart-Triggers-systemd-tmpfiles-resetup
 
 [Service]
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
… 99 more lines
```
