# upstream-file-changed-etc-systemd-system-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/system
Run: agent/update-2026-12-06 (2026-12-06), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/accounts-daemon.service.d/overrides.conf /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/accounts-daemon.service.d/overrides.conf
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/accounts-daemon.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -5,7 +5,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/66a5n7h4n8npxz0mqdb0rq82820bp1y3-system-path/share"
+Environment="XDG_DATA_DIRS=/nix/store/m1gfpvxd33c34f4n5mns77xdf3vyqhh2-system-path/share"
 
 [Install]
 WantedBy=graphical.target
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/colord.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/colord.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/colord.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorManager
-ExecStart=/nix/store/bf9vwkaydj379rbqmvshffbc0ndv0dpz-colord-1.4.8/libexec/colord
+ExecStart=/nix/store/dzhrcw02xs7qsbczg9g3l8sw1pp013wa-colord-1.4.8/libexec/colord
 User=colord
 PrivateTmp=yes
 ProtectSystem=strict
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/configure-printer@.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/configure-printer@.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/configure-printer@.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 After=cups.socket
 
 [Service]
-ExecStart=/nix/store/ddby3fzgs246vria97qsid16qr8lnzf3-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
+ExecStart=/nix/store/qa8hahzl3ci93cph0zq1r0ypallv7w5i-system-config-printer-1.5.18/etc/udev/udev-configure-printer add "%i"
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus-broker.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus-broker.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
@@ -15,7 +15,7 @@
 ProtectSystem=full
 PrivateTmp=true
 PrivateDevices=true
-ExecStart=/nix/store/j2z1glsqq0nb19hqlf50j36b3ndzq1zj-dbus-broker-37/bin/dbus-broker-launch --scope system --audit
+ExecStart=/nix/store/qs9kg107iavqwin0ccnbnzhbj8ih4v7p-dbus-broker-37/bin/dbus-broker-launch --scope system --audit
 
 [Install]
 Alias=dbus.service
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus-broker.service.d/overrides.conf /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus-broker.service.d/overrides.conf
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 [Unit]
 RequiresMountsFor=/tmp
-X-Restart-Triggers=/nix/store/ah0hjm7pv9m5nvrdz8983scl7sijrk0k-X-Restart-Triggers-dbus-broker
+X-Restart-Triggers=/nix/store/qnd4fl3a4aggq34jhz4j192zp46cb6fl-X-Restart-Triggers-dbus-broker
 
 [Service]
 Environment="LD_LIBRARY_PATH=/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/lib"
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
@@ -15,7 +15,7 @@
 ProtectSystem=full
 PrivateTmp=true
 PrivateDevices=true
-ExecStart=/nix/store/j2z1glsqq0nb19hqlf50j36b3ndzq1zj-dbus-broker-37/bin/dbus-broker-launch --scope system --audit
+ExecStart=/nix/store/qs9kg107iavqwin0ccnbnzhbj8ih4v7p-dbus-broker-37/bin/dbus-broker-launch --scope system --audit
 
 [Install]
 Alias=dbus.service
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/generate-shutdown-ramfs.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/generate-shutdown-ramfs.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/l66ry76y79sqzd558dpdaz3am1faqr69-shutdown-ramfs-contents.json /run/initramfs
+ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/6l0n26yv27afrj9lxk3i25dckxydfpjj-shutdown-ramfs-contents.json /run/initramfs
 LockPersonality=true
 MemoryDenyWriteExecute=true
 PrivateNetwork=true
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/home-manager-khamui.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/home-manager-khamui.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 Environment="QT_QPA_PLATFORM=offscreen"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-StopIfChanged=false
-ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/i90mr7dgs5lc20rhxm8gvgrfmbivw2k6-home-manager-generation
+ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/z444c1q126hx8l154wa5dghdjsidmn7n-home-manager-generation
 RemainAfterExit=yes
 SyslogIdentifier=hm-activate-khamui
 TimeoutStartSec=5m
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/home-manager-khamui.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/home-manager-khamui.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/home-manager-khamui.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 Environment="QT_QPA_PLATFORM=offscreen"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 X-StopIfChanged=false
-ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/i90mr7dgs5lc20rhxm8gvgrfmbivw2k6-home-manager-generation
+ExecStart=/nix/store/502jdgq5ccs1ql2ha1kyrj6x30zck5pi-hm-setup-env /nix/store/z444c1q126hx8l154wa5dghdjsidmn7n-home-manager-generation
 RemainAfterExit=yes
 SyslogIdentifier=hm-activate-khamui
 TimeoutStartSec=5m
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/nscd.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/nscd.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/nscd.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/nscd.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 Environment=NSNCD_HANDOFF_TIMEOUT=10
-ExecStart=/nix/store/7j9cvbrbky5k1s4nkc39fp6vd7aysp22-nsncd-1.5.3/bin/nsncd
+ExecStart=/nix/store/0dp630y5xqchgaxshr2w5rwnfhvfhv47-nsncd-1.6.0/bin/nsncd
 Group=nscd
 NoNewPrivileges=true
 PIDFile=/run/nscd/nscd.pid
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/tlp.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/tlp.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/multi-user.target.wants/tlp.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/multi-user.target.wants/tlp.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,9 +12,9 @@
 [Service]
 Type=oneshot
 RemainAfterExit=yes
-ExecStart=/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/sbin/tlp init start
-ExecReload=/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/sbin/tlp start
-ExecStop=/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/sbin/tlp init stop
+ExecStart=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp init start
+ExecReload=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp start
+ExecStop=/nix/store/79r1w81jd39fyv8akdnd82avgjrh9dhg-tlp-1.10.2/sbin/tlp init stop
 
 # Lockdown
 LockPersonality=yes
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nscd.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nscd.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nscd.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nscd.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 Environment=NSNCD_HANDOFF_TIMEOUT=10
-ExecStart=/nix/store/7j9cvbrbky5k1s4nkc39fp6vd7aysp22-nsncd-1.5.3/bin/nsncd
+ExecStart=/nix/store/0dp630y5xqchgaxshr2w5rwnfhvfhv47-nsncd-1.6.0/bin/nsncd
 Group=nscd
 NoNewPrivileges=true
 PIDFile=/run/nscd/nscd.pid
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nss-lookup.target.requires/nscd.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nss-lookup.target.requires/nscd.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nss-lookup.target.requires/nscd.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nss-lookup.target.requires/nscd.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 Environment=NSNCD_HANDOFF_TIMEOUT=10
-ExecStart=/nix/store/7j9cvbrbky5k1s4nkc39fp6vd7aysp22-nsncd-1.5.3/bin/nsncd
+ExecStart=/nix/store/0dp630y5xqchgaxshr2w5rwnfhvfhv47-nsncd-1.6.0/bin/nsncd
 Group=nscd
 NoNewPrivileges=true
 PIDFile=/run/nscd/nscd.pid
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nss-user-lookup.target.requires/nscd.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nss-user-lookup.target.requires/nscd.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/nss-user-lookup.target.requires/nscd.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/nss-user-lookup.target.requires/nscd.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
 Environment=NSNCD_HANDOFF_TIMEOUT=10
-ExecStart=/nix/store/7j9cvbrbky5k1s4nkc39fp6vd7aysp22-nsncd-1.5.3/bin/nsncd
+ExecStart=/nix/store/0dp630y5xqchgaxshr2w5rwnfhvfhv47-nsncd-1.6.0/bin/nsncd
 Group=nscd
 NoNewPrivileges=true
 PIDFile=/run/nscd/nscd.pid
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/polkit.service.d/overrides.conf /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/polkit.service.d/overrides.conf
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/polkit.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/polkit.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 [Unit]
 X-Reload-Triggers=/nix/store/yyd1znb2l9cpiv58a8zkhs5cvy6cd1gn-X-Reload-Triggers-polkit
-X-Restart-Triggers=/nix/store/7y7qpbnafhqrxwrxw4f62fx29a7bxws8-X-Restart-Triggers-polkit
+X-Restart-Triggers=/nix/store/47mkw6lc89jiq9jvvwnqnpgnm1mpm56j-X-Restart-Triggers-polkit
 
 [Service]
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/shutdown.target.wants/generate-shutdown-ramfs.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/shutdown.target.wants/generate-shutdown-ramfs.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/shutdown.target.wants/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/shutdown.target.wants/generate-shutdown-ramfs.service	1970-01-01 01:00:01.000000000 +0100
@@ -9,7 +9,7 @@
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/l66ry76y79sqzd558dpdaz3am1faqr69-shutdown-ramfs-contents.json /run/initramfs
+ExecStart=/nix/store/y8v2bsm5rv66mj82822q0p8sm94slm2l-make-initrd-ng-0.1.0/bin/make-initrd-ng /nix/store/6l0n26yv27afrj9lxk3i25dckxydfpjj-shutdown-ramfs-contents.json /run/initramfs
 LockPersonality=true
 MemoryDenyWriteExecute=true
 PrivateNetwork=true
diff -ru /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/sleep.target.wants/tlp-sleep.service /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/sleep.target.wants/tlp-sleep.service
--- /nix/store/xhv96s6gv4434m3fyrggzbkax8p5c58x-system-units/sleep.target.wants/tlp-sleep.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/l927anfzl3pj307rvgl20kjxdkn3i47g-system-units/sleep.target.wants/tlp-sleep.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,8 +12,8 @@
 [Service]
 Type=oneshot
 RemainAfterExit=yes
-ExecStart=/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/sbin/tlp suspend
-ExecStop=/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/sbin/tlp resume
… 70 more lines
```
