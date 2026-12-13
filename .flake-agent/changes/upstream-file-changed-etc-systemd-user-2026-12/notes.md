# upstream-file-changed-etc-systemd-user-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/systemd/user
Run: agent/update-2026-12-13 (2026-12-13), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/blueman-applet.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/blueman-applet.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/blueman-applet.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Applet
-ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/bin/blueman-applet
+ExecStart=/nix/store/hgjf59ydckgakmds29gryl4si2lln44q-blueman-2.4.6/bin/blueman-applet
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/blueman-manager.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/blueman-manager.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/blueman-manager.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.blueman.Manager
-ExecStart=/nix/store/6r5fsankr4inv2fl725gjx140ncmrm8g-blueman-2.4.6/bin/blueman-manager
+ExecStart=/nix/store/hgjf59ydckgakmds29gryl4si2lln44q-blueman-2.4.6/bin/blueman-manager
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/colord-session.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/colord-session.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/colord-session.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,4 +4,4 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.ColorHelper
-ExecStart=/nix/store/dzhrcw02xs7qsbczg9g3l8sw1pp013wa-colord-1.4.8/libexec/colord-session
+ExecStart=/nix/store/4wcpls5pgkqxpdn397npbpbfayv2m7aj-colord-1.4.8/libexec/colord-session
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/dbus-broker.service.d/overrides.conf /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/dbus-broker.service.d/overrides.conf
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/dbus-broker.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,5 +1,5 @@
 [Unit]
-X-Restart-Triggers=/nix/store/h68bcfrdavg7j6yndqg1gwbdxahwyk8m-X-Restart-Triggers-dbus-broker
+X-Restart-Triggers=/nix/store/npj9301ns2ihfg2lqn2d4ga0wh6cf35f-X-Restart-Triggers-dbus-broker
 
 [Service]
 Environment="LOCALE_ARCHIVE=/nix/store/m300kbqv89xf2x597sx5p1dfrkmnfb59-glibc-locales-2.44-57/lib/locale/locale-archive"
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-afc-volume-monitor.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-afc-volume-monitor.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-afc-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-afc-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfs-afc-volume-monitor
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfs-afc-volume-monitor
 Type=dbus
 BusName=org.gtk.vfs.AfcVolumeMonitor
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-daemon.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-daemon.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-daemon.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-daemon.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfsd
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfsd
 Type=dbus
 BusName=org.gtk.vfs.Daemon
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-goa-volume-monitor.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-goa-volume-monitor.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-goa-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-goa-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfs-goa-volume-monitor
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfs-goa-volume-monitor
 Type=dbus
 BusName=org.gtk.vfs.GoaVolumeMonitor
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-gphoto2-volume-monitor.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-gphoto2-volume-monitor.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-gphoto2-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-gphoto2-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfs-gphoto2-volume-monitor
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfs-gphoto2-volume-monitor
 Type=dbus
 BusName=org.gtk.vfs.GPhoto2VolumeMonitor
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-metadata.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-metadata.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-metadata.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-metadata.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfsd-metadata
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfsd-metadata
 Type=dbus
 BusName=org.gtk.vfs.Metadata
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-mtp-volume-monitor.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-mtp-volume-monitor.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-mtp-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-mtp-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfs-mtp-volume-monitor
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfs-mtp-volume-monitor
 Type=dbus
 BusName=org.gtk.vfs.MTPVolumeMonitor
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-udisks2-volume-monitor.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-udisks2-volume-monitor.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/gvfs-udisks2-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/gvfs-udisks2-volume-monitor.service	1970-01-01 01:00:01.000000000 +0100
@@ -3,7 +3,7 @@
 PartOf=graphical-session.target
 
 [Service]
-ExecStart=/nix/store/7v24jd0vdhw3wwy8mxkpnczhayrpgq3g-gvfs-1.62.0/libexec/gvfs-udisks2-volume-monitor
+ExecStart=/nix/store/nixnfvdyk6s0fpzzggpyi2157bigg3id-gvfs-1.62.0/libexec/gvfs-udisks2-volume-monitor
 Type=dbus
 BusName=org.gtk.vfs.UDisks2VolumeMonitor
 Slice=session.slice
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/pipewire.service.wants/wireplumber.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/pipewire.service.wants/wireplumber.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/pipewire.service.wants/wireplumber.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/pipewire.service.wants/wireplumber.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 SystemCallArchitectures=native
 SystemCallFilter=@system-service mincore
 Type=simple
-ExecStart=/nix/store/kaxdkpmsgxq191lwblqwka20nrbpbyna-wireplumber-0.5.19/bin/wireplumber
+ExecStart=/nix/store/4b72l4kzg6ndda507gmxxadlzxcy4msx-wireplumber-0.5.20/bin/wireplumber
 Restart=on-failure
 Slice=session.slice
 Environment=GIO_USE_VFS=local
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/thunar.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/thunar.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/thunar.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/thunar.service	1970-01-01 01:00:01.000000000 +0100
@@ -4,7 +4,7 @@
 
 [Service]
 Type=dbus
-ExecStart=/nix/store/kn3niwmhfp00rsp8fbdh6ms7hcypgvpi-thunar-4.20.10/bin/Thunar --daemon
+ExecStart=/nix/store/zfgnd8mvmnc80yx9hljgx16ywsj0v0d9-thunar-4.20.10/bin/Thunar --daemon
 # This is the name that is taken second, so by the time this one is taken,
 # we know everything is good.
 BusName=org.xfce.FileManager
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber.service	1970-01-01 01:00:01.000000000 +0100
@@ -11,7 +11,7 @@
 SystemCallArchitectures=native
 SystemCallFilter=@system-service mincore
 Type=simple
-ExecStart=/nix/store/kaxdkpmsgxq191lwblqwka20nrbpbyna-wireplumber-0.5.19/bin/wireplumber
+ExecStart=/nix/store/4b72l4kzg6ndda507gmxxadlzxcy4msx-wireplumber-0.5.20/bin/wireplumber
 Restart=on-failure
 Slice=session.slice
 Environment=GIO_USE_VFS=local
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber@.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber@.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber@.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber@.service	1970-01-01 01:00:01.000000000 +0100
@@ -16,7 +16,7 @@
 SystemCallArchitectures=native
 SystemCallFilter=@system-service mincore
 Type=simple
-ExecStart=/nix/store/kaxdkpmsgxq191lwblqwka20nrbpbyna-wireplumber-0.5.19/bin/wireplumber -p %i
+ExecStart=/nix/store/4b72l4kzg6ndda507gmxxadlzxcy4msx-wireplumber-0.5.20/bin/wireplumber -p %i
 Restart=on-failure
 Slice=session.slice
 Environment=GIO_USE_VFS=local
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber.service.d/overrides.conf /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber.service.d/overrides.conf
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/wireplumber.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/wireplumber.service.d/overrides.conf	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 Environment="LV2_PATH=/nix/store/zabl2m7ria397sn79n66hfdqajz2y88z-wireplumber-lv2-plugins/lib/lv2"
 Environment="PATH=/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/bin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/bin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/bin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin:/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12/sbin:/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0/sbin:/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12/sbin:/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/sbin:/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/sbin"
 Environment="TZDIR=/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f/share/zoneinfo"
-Environment="XDG_DATA_DIRS=/nix/store/fhj0mmf2bgqcz7860xgkd4c7z33bqrvj-wireplumber-configs/share:/nix/store/kaxdkpmsgxq191lwblqwka20nrbpbyna-wireplumber-0.5.19/share"
+Environment="XDG_DATA_DIRS=/nix/store/fhj0mmf2bgqcz7860xgkd4c7z33bqrvj-wireplumber-configs/share:/nix/store/4b72l4kzg6ndda507gmxxadlzxcy4msx-wireplumber-0.5.20/share"
 
 [Install]
 WantedBy=pipewire.service
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/xdg-desktop-portal-gtk.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/xdg-desktop-portal-gtk.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/xdg-desktop-portal-gtk.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/xdg-desktop-portal-gtk.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,4 +6,4 @@
 [Service]
 Type=dbus
 BusName=org.freedesktop.impl.portal.desktop.gtk
-ExecStart=/nix/store/z25xyfghw6rlvqkrr9hyk5pw0hg7g3zz-xdg-desktop-portal-gtk-1.15.3/libexec/xdg-desktop-portal-gtk
+ExecStart=/nix/store/sns3kwnxki8lfajr0ipk7ay3kmpw69ma-xdg-desktop-portal-gtk-1.15.3/libexec/xdg-desktop-portal-gtk
diff -ru /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/xdg-desktop-portal-rewrite-launchers.service /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/xdg-desktop-portal-rewrite-launchers.service
--- /nix/store/3vdsv25h9swq8xlg49ic3nwfv1bs909c-user-units/xdg-desktop-portal-rewrite-launchers.service	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/zgwvyfdaz5jilj3wgy8ng7sjikd4bmpf-user-units/xdg-desktop-portal-rewrite-launchers.service	1970-01-01 01:00:01.000000000 +0100
@@ -6,7 +6,7 @@
 
 [Service]
 Type=oneshot
-ExecStart=/nix/store/62f19gh44fj2bbj5j4l34kq0h1lp77x4-xdg-desktop-portal-1.22.1/libexec/xdg-desktop-portal-rewrite-launchers
+ExecStart=/nix/store/2907vcfb5jl29x9h3z6jkyl0di4bx1dj-xdg-desktop-portal-1.22.1/libexec/xdg-desktop-portal-rewrite-launchers
 Slice=session.slice
… 53 more lines
```
