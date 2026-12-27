# upstream-file-changed-etc-systemd-user-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/user
Run: agent/update-2026-12-27 (2026-12-27), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/blueman-applet.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/blueman-applet.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Applet
-ExecStart=/nix/store/qqvzmxjw37rq7vx3nany01fqx33i3mka-blueman-2.4.6/bin/blueman-applet
+ExecStart=/nix/store/cjcib01xiw1zfxx7aln5ai8qpq0ph8dy-blueman-2.4.6/bin/blueman-applet
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/blueman-manager.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/blueman-manager.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Manager
-ExecStart=/nix/store/qqvzmxjw37rq7vx3nany01fqx33i3mka-blueman-2.4.6/bin/blueman-manager
+ExecStart=/nix/store/cjcib01xiw1zfxx7aln5ai8qpq0ph8dy-blueman-2.4.6/bin/blueman-manager
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/colord-session.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/colord-session.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorHelper
-ExecStart=/nix/store/ccld4j3g3lf216k1qs1ddd7r5jpb4kyn-colord-1.4.8/libexec/colord-session
+ExecStart=/nix/store/bs32imswnxcqg19mzf05kbsjwamdsksf-colord-1.4.8/libexec/colord-session
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-broker.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-broker.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-broker.service	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 [Service]
 Type=notify-reload
 Sockets=dbus.socket
-ExecStart=/nix/store/r42f88rp1ypbgp5ngwf6sk5pf9r71h7v-dbus-broker-37/bin/dbus-broker-launch --scope user
+ExecStart=/nix/store/sa17322zy3h43ngvvq4xaaw56ch6jl8b-dbus-broker-37/bin/dbus-broker-launch --scope user
 Slice=session.slice
 
 [Install]
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-broker.service.d/overrides.conf /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-broker.service.d/overrides.conf
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,8 +1,8 @@
 [Unit]
-X-Restart-Triggers=/nix/store/fk9jhssnikbf7dw8hzv6pbf6d69dv45l-X-Restart-Triggers-dbus-broker
+X-Restart-Triggers=/nix/store/bz3d9m9iw4gmi4p6j0p7qpi45v8jldma-X-Restart-Triggers-dbus-broker
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
-Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/5wbp5l6nn70pzmsdixj80pjcga36gmwg-glibc-locales-2.44-94/lib/locale/locale-archive"
+Environment="PATH=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/bin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/bin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin:/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/sbin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/sbin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/sbin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/sbin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/8pqag725p81b3s3px1mds8nbpgl0b72c-tzdata-2026f/share/zoneinfo"
 X-ReloadIfChanged=true
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.bluez.obex.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.bluez.obex.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.bluez.obex.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.bluez.obex.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 [Service]
 Type=dbus
 BusName=org.bluez.obex
-ExecStart=/nix/store/vhy3r673vs3d3n38bjf0gsm36brhd68k-bluez-5.87/libexec/bluetooth/obexd
+ExecStart=/nix/store/z7l57h1alss0bimhagl5jphv9aqdxdk2-bluez-5.87/libexec/bluetooth/obexd
 
 [Install]
 Alias=dbus-org.bluez.obex.service
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.import1.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.import1.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.import1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.import1.service	1970-01-01 01:00:01.000000000 +0100
@@ -14,7 +14,7 @@
 
 [Service]
 Type=notify
-ExecStart=/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/lib/systemd/systemd-importd --user
+ExecStart=/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/lib/systemd/systemd-importd --user
 BusName=org.freedesktop.import1
 KillMode=mixed
 NoNewPrivileges=yes
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.machine1.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.machine1.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.machine1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.machine1.service	1970-01-01 01:00:01.000000000 +0100
@@ -16,7 +16,7 @@
 
 [Service]
 BusName=org.freedesktop.machine1
-ExecStart=/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/lib/systemd/systemd-machined --user
+ExecStart=/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/lib/systemd/systemd-machined --user
 LockPersonality=yes
 MemoryDenyWriteExecute=yes
 NoNewPrivileges=yes
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.portable1.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.portable1.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus-org.freedesktop.portable1.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus-org.freedesktop.portable1.service	1970-01-01 01:00:01.000000000 +0100
@@ -13,7 +13,7 @@
 Documentation=man:org.freedesktop.portable1(5)
 
 [Service]
-ExecStart=/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/lib/systemd/systemd-portabled --user
+ExecStart=/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/lib/systemd/systemd-portabled --user
 BusName=org.freedesktop.portable1
 MemoryDenyWriteExecute=yes
 NoNewPrivileges=yes
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.service	1970-01-01 01:00:01.000000000 +0100
@@ -10,7 +10,7 @@
 [Service]
 Type=notify-reload
 Sockets=dbus.socket
-ExecStart=/nix/store/r42f88rp1ypbgp5ngwf6sk5pf9r71h7v-dbus-broker-37/bin/dbus-broker-launch --scope user
+ExecStart=/nix/store/sa17322zy3h43ngvvq4xaaw56ch6jl8b-dbus-broker-37/bin/dbus-broker-launch --scope user
 Slice=session.slice
 
 [Install]
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.service.d/overrides.conf /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.service.d/overrides.conf
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,7 +1,7 @@
 [Unit]
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
-Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/5wbp5l6nn70pzmsdixj80pjcga36gmwg-glibc-locales-2.44-94/lib/locale/locale-archive"
+Environment="PATH=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/bin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/bin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin:/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/sbin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/sbin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/sbin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/sbin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/8pqag725p81b3s3px1mds8nbpgl0b72c-tzdata-2026f/share/zoneinfo"
 X-ReloadIfChanged=true
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.socket /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.socket
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dbus.socket	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dbus.socket	1970-01-01 01:00:01.000000000 +0100
@@ -3,4 +3,4 @@
 
 [Socket]
 ListenStream=%t/bus
-ExecStartPost=-/nix/store/lsd3kfs0kbf0hzs8n669iwapy8kfhyvi-systemd-minimal-262.2/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus
+ExecStartPost=-/run/current-system/sw/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dconf.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dconf.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/dconf.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/dconf.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,6 +3,6 @@
 Documentation=man:dconf-service(1)
 
 [Service]
-ExecStart=/nix/store/gss30ycpjq1p3p3kjq665lniy4ybx2ld-dconf-51.0-lib/libexec/dconf-service
+ExecStart=/nix/store/yv1vvk0miyfp1igv5kcp9bwcys4rks31-dconf-51.0-lib/libexec/dconf-service
 Type=dbus
 BusName=ca.desrt.dconf
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/default.target.wants/gcr-ssh-agent.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/default.target.wants/gcr-ssh-agent.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/default.target.wants/gcr-ssh-agent.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/default.target.wants/gcr-ssh-agent.service	1970-01-01 01:00:01.000000000 +0100
@@ -7,7 +7,7 @@
 Type=simple
 StandardError=journal
 Environment=SSH_AUTH_SOCK=%t/gcr/ssh
-ExecStart=/nix/store/qadmj37lfvpbwbw5hsil43bh2aqby82y-gcr-4.4.1/libexec/gcr-ssh-agent --base-dir %t/gcr
+ExecStart=/nix/store/n8fhp1vhkxjy43vx52v52xc125rn43fk-gcr-4.4.1/libexec/gcr-ssh-agent --base-dir %t/gcr
 Restart=on-failure
 
 [Install]
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/default.target.wants/nixos-activation.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/default.target.wants/nixos-activation.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/default.target.wants/nixos-activation.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/default.target.wants/nixos-activation.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,11 +3,11 @@
 Description=Run user-specific NixOS activation
 
 [Service]
-Environment="LOCALE_ARCHIVE=/nix/store/asxl3illjcwx4n3madw8x8i9q0pwccyq-glibc-locales-2.44-79/lib/locale/locale-archive"
-Environment="PATH=/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/bin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/bin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/bin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin:/nix/store/dq6g7c4js4914pngiy51mj19jj1fnd27-coreutils-9.12/sbin:/nix/store/m1zh4kxi9s7ybkngk8lhxvsvjss4nr9s-findutils-4.11.0/sbin:/nix/store/pmdmv5gj97smzc0c41x1lf7qvw57qjgq-gnugrep-3.12/sbin:/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/sbin:/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/sbin"
-Environment="TZDIR=/nix/store/iwd7kh1qhwy4zchb8bgf8kv1jhhgl62c-tzdata-2026f/share/zoneinfo"
+Environment="LOCALE_ARCHIVE=/nix/store/5wbp5l6nn70pzmsdixj80pjcga36gmwg-glibc-locales-2.44-94/lib/locale/locale-archive"
+Environment="PATH=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/bin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/bin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin:/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/sbin:/nix/store/aip8pyd4fmhisi71n0idkrwwf7pmdwdm-findutils-4.11.0/sbin:/nix/store/m7jirv8x3x7v6sipqjpr48xym780j0ka-gnugrep-3.12/sbin:/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/sbin:/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/sbin"
+Environment="TZDIR=/nix/store/8pqag725p81b3s3px1mds8nbpgl0b72c-tzdata-2026f/share/zoneinfo"
 X-RestartIfChanged=false
-ExecStart=/nix/store/0zg3cnhd2s4jky0x705nfmcnnmp8xqnv-unit-script-nixos-activation-start/bin/nixos-activation-start 
+ExecStart=/nix/store/k0xwxrmv7ny17brkcap947kq6583lczl-unit-script-nixos-activation-start/bin/nixos-activation-start 
 RemainAfterExit=true
 Type=oneshot
 
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/filter-chain.service /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/filter-chain.service
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/filter-chain.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/filter-chain.service	1970-01-01 01:00:01.000000000 +0100
@@ -12,7 +12,7 @@
 SystemCallArchitectures=native
 SystemCallFilter=@system-service
 Type=simple
-ExecStart=/nix/store/wqxalvhdck5pdxyfmjshjdlfvpbma095-pipewire-1.6.12/bin/pipewire -c filter-chain.conf
+ExecStart=/nix/store/qq7ad6iwfcjaa2f5j00dxfrfcm5lcyz5-pipewire-1.6.12/bin/pipewire -c filter-chain.conf
 Restart=on-failure
 Slice=session.slice
 
diff -ru /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/filter-chain.service.d/overrides.conf /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/filter-chain.service.d/overrides.conf
--- /nix/store/3hcqfzyrsldcqy80ndafw9vvfpgx4igw-user-units/filter-chain.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/h580rw1m88lx3vb084c2l44qrfr1gbm7-user-units/filter-chain.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,8 +1,8 @@
 [Unit]
 
 [Service]
-Environment="LADSPA_PATH=/nix/store/w529ybh871cxysdk2hfkrwlg8my4ha35-pipewire-ladspa-plugins/lib/ladspa"
… 523 more lines
```
