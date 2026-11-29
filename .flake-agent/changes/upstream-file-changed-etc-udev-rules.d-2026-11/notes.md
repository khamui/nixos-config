# upstream-file-changed-etc-udev-rules.d-2026-11

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/udev/rules.d
Run: agent/update-2026-11-29 (2026-11-29), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/00-path.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/00-path.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/00-path.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/00-path.rules	1970-01-01 01:00:01.000000000 +0100
@@ -1 +1 @@
-ENV{PATH}="/nix/store/f6610j3j33q5vl9x6mzl4f43xkpr1sav-udev-path/bin:/nix/store/f6610j3j33q5vl9x6mzl4f43xkpr1sav-udev-path/sbin"
+ENV{PATH}="/nix/store/653drmwyixs4922a1h3zbkykjabaakn0-udev-path/bin:/nix/store/653drmwyixs4922a1h3zbkykjabaakn0-udev-path/sbin"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/10-dm.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/10-dm.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/10-dm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/10-dm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -61,7 +61,7 @@
 # kernel version 2.6.31. Therefore, we can use this feature with
 # kernels >= 2.6.31 only. Cookie is not decoded for remove event.
 ENV{DM_COOKIE}!="?*", GOTO="dm_no_cookie"
-IMPORT{program}="/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/dmsetup udevflags $env{DM_COOKIE}"
+IMPORT{program}="/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/dmsetup udevflags $env{DM_COOKIE}"
 
 # Store the original flag from the cookie as DM_COOKIE_DISABLE_OTHER_RULES_FLAG
 # in the udev db. DM_UDEV_DISABLE_OTHER_RULES_FLAG will be or'd with other
@@ -131,10 +131,10 @@
 # so we also have to call dmsetup if the kernel version used
 # is in between these releases.
 TEST=="dm", ENV{DM_NAME}="$attr{dm/name}", ENV{DM_UUID}="$attr{dm/uuid}", ENV{.DM_SUSPENDED}="$attr{dm/suspended}"
-TEST!="dm", IMPORT{program}="/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o name,uuid,suspended"
+TEST!="dm", IMPORT{program}="/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o name,uuid,suspended"
 
 ENV{.DM_SUSPENDED}=="?*", GOTO="dm_suspended_set"
-TEST=="dm", IMPORT{program}="/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o suspended"
+TEST=="dm", IMPORT{program}="/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o suspended"
 # dmsetup tool provides suspended state information in textual
 # form with values "Suspended"/"Active". We translate it to
 # 0/1 respectively to be consistent with sysfs values.
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/11-dm-lvm.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/11-dm-lvm.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/11-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/11-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -18,7 +18,7 @@
 ENV{DM_UUID}!="LVM-?*", GOTO="lvm_end"
 
 # Use DM name and split it up into its VG/LV/layer constituents.
-IMPORT{program}="/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/dmsetup splitname --nameprefixes --noheadings --rows $env{DM_NAME}"
+IMPORT{program}="/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/dmsetup splitname --nameprefixes --noheadings --rows $env{DM_NAME}"
 
 # DM_SUBSYSTEM_UDEV_FLAG0 is the 'NOSCAN' flag for LVM subsystem.
 # This flag is used to temporarily disable selected rules to prevent any
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/64-btrfs.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/64-btrfs.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/64-btrfs.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/64-btrfs.rules	1970-01-01 01:00:01.000000000 +0100
@@ -12,6 +12,6 @@
 ENV{ID_BTRFS_READY}=="0", ENV{SYSTEMD_READY}="0"
 
 # reconsider pending devices in case when multidevice volume awaits
-ENV{ID_BTRFS_READY}=="1", RUN+="/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin/udevadm trigger -s block -p ID_BTRFS_READY=0"
+ENV{ID_BTRFS_READY}=="1", RUN+="/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin/udevadm trigger -s block -p ID_BTRFS_READY=0"
 
 LABEL="btrfs_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/65-integration.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/65-integration.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/65-integration.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/65-integration.rules	1970-01-01 01:00:01.000000000 +0100
@@ -12,13 +12,16 @@
 # Bluetooth devices: External by default.
 ENV{ID_BUS}=="bluetooth", ENV{ID_INTEGRATION}="external", GOTO="libinput_integration_compat"
 
-# USB devices: Internal if it's connected to a fixed port, external to a removable and if it's unknown we use the main parent device attribute.
-ENV{ID_BUS}!="usb", GOTO="usb_integration_end"
-DRIVERS=="usb", ATTRS{maxchild}=="0", ATTRS{removable}=="fixed", ENV{ID_INTEGRATION}="internal", GOTO="libinput_integration_compat"
-DRIVERS=="usb", ATTRS{maxchild}=="0", ATTRS{removable}=="removable", ENV{ID_INTEGRATION}="external", GOTO="libinput_integration_compat"
-DRIVERS=="usb", ATTRS{devpath}!="0", ATTRS{removable}=="fixed", ENV{ID_INTEGRATION}="internal", GOTO="libinput_integration_compat"
-DRIVERS=="usb", ATTRS{devpath}!="0", ATTRS{removable}=="removable|unknown", ENV{ID_INTEGRATION}="external", GOTO="libinput_integration_compat"
-LABEL="usb_integration_end"
+# USB devices
+ENV{ID_BUS}!="usb", GOTO="libinput_integration_compat"
+# Do not set integration for the USB root device.
+SUBSYSTEM=="usb", ATTR{devpath}=="0", GOTO="libinput_integration_compat"
+# Assume the device is external if any parent USB device is removable.
+DRIVERS=="usb", ATTRS{removable}=="removable", ENV{ID_INTEGRATION}="external", GOTO="libinput_integration_compat"
+# If no parent device is removable, check for fixed parent devices to assume it is internal.
+DRIVERS=="usb", ATTRS{removable}=="fixed", ENV{ID_INTEGRATION}="internal", GOTO="libinput_integration_compat"
+# Fallback: if all devices in the USB chain are unknown, assume it is external.
+ENV{ID_INTEGRATION}="external", GOTO="libinput_integration_compat"
 
 # libinput compatibility, must be loaded before 70-touchpad.rules to allow hwdb quirks to override.
 LABEL="libinput_integration_compat"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-bcache.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-bcache.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-bcache.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-bcache.rules	1970-01-01 01:00:01.000000000 +0100
@@ -18,7 +18,7 @@
 
 LABEL="bcache_backing_found"
 RUN{builtin}+="kmod load bcache"
-RUN+="/nix/store/lfm00fnq66xfgbn099vqckabyl5jllz6-bash-interactive-5.3p20/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register'"
+RUN+="/nix/store/f2vx9dwv62pmwpz26nsv94kq5jb7b3gp-bash-interactive-5.3p20/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register'"
 LABEL="bcache_backing_end"
 
 # Cached devices: symlink
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-dm-lvm.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-dm-lvm.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -85,8 +85,8 @@
 # TODO: adjust the output of vgchange -aay so that
 # it's better suited to appearing in the journal.
 
-IMPORT{program}="/nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/lvm pvscan --cache --listvg --checkcomplete --vgonline --autoactivation event --udevoutput --journal=output $env{DEVNAME}"
-ENV{LVM_VG_NAME_COMPLETE}=="?*", RUN+="/run/current-system/systemd/bin/systemd-run --no-block --property DefaultDependencies=no --unit lvm-activate-$env{LVM_VG_NAME_COMPLETE} /nix/store/h6h6m3n4mhrhgs41svj65kf1j37jya58-lvm2-2.03.41-bin/bin/lvm vgchange -aay --autoactivation event $env{LVM_VG_NAME_COMPLETE}"
+IMPORT{program}="/nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/lvm pvscan --cache --listvg --checkcomplete --vgonline --autoactivation event --udevoutput --journal=output $env{DEVNAME}"
+ENV{LVM_VG_NAME_COMPLETE}=="?*", RUN+="/run/current-system/systemd/bin/systemd-run --no-block --property DefaultDependencies=no --unit lvm-activate-$env{LVM_VG_NAME_COMPLETE} /nix/store/rjmfiriib6n70a00rdr5svzwa8abj1mg-lvm2-2.03.41-bin/bin/lvm vgchange -aay --autoactivation event $env{LVM_VG_NAME_COMPLETE}"
 GOTO="lvm_end"
 
 LABEL="lvm_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-libmtp.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-libmtp.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/69-libmtp.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/69-libmtp.rules	1970-01-01 01:00:01.000000000 +0100
@@ -35,6 +35,6 @@
 ATTR{idVendor}=="1395", ATTR{idProduct}=="0280", GOTO="libmtp_rules_end"
 
 # Autoprobe vendor-specific, communication and PTP devices
-ENV{ID_MTP_DEVICE}!="1", ENV{MTP_NO_PROBE}!="1", ENV{COLOR_MEASUREMENT_DEVICE}!="1", ENV{ID_GPHOTO}!="1", ENV{libsane_matched}!="yes", ATTR{bDeviceClass}=="00|02|06|ef|ff", PROGRAM="/nix/store/aivvdav578dlc9al52p9i1rls8vhkn6d-libmtp-1.1.23/lib/udev/mtp-probe /sys$env{DEVPATH} $attr{busnum} $attr{devnum}", RESULT=="1", SYMLINK+="libmtp-%k", ENV{ID_MTP_DEVICE}="1", ENV{ID_MEDIA_PLAYER}="1"
+ENV{ID_MTP_DEVICE}!="1", ENV{MTP_NO_PROBE}!="1", ENV{COLOR_MEASUREMENT_DEVICE}!="1", ENV{ID_GPHOTO}!="1", ENV{libsane_matched}!="yes", ATTR{bDeviceClass}=="00|02|06|ef|ff", PROGRAM="/nix/store/q4djnqklmhw2xr89yzakqsj9r3bmgi2j-libmtp-1.1.23/lib/udev/mtp-probe /sys$env{DEVPATH} $attr{busnum} $attr{devnum}", RESULT=="1", SYMLINK+="libmtp-%k", ENV{ID_MTP_DEVICE}="1", ENV{ID_MEDIA_PLAYER}="1"
 
 LABEL="libmtp_rules_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/70-printers.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/70-printers.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/70-printers.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/70-printers.rules	1970-01-01 01:00:01.000000000 +0100
@@ -8,4 +8,4 @@
 # 7/1/2 - device with bidirectional USB, managed by usb backend
 # 7/1/3 - device with special USB protocol, managed by hp backend
 # 7/1/4 - device with IPP over USB protocol, managed by ipp-usb daemon
-ACTION=="remove", SUBSYSTEM=="usb", ENV{INTERFACE}=="7/1/*", ENV{INTERFACE}!="7/1/4", RUN+="/nix/store/xlw815rz9vijhf7syl70p0q7pdwkvp7i-system-config-printer-1.5.18/etc/udev/udev-configure-printer remove %p"
+ACTION=="remove", SUBSYSTEM=="usb", ENV{INTERFACE}=="7/1/*", ENV{INTERFACE}!="7/1/4", RUN+="/nix/store/ddby3fzgs246vria97qsid16qr8lnzf3-system-config-printer-1.5.18/etc/udev/udev-configure-printer remove %p"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/71-seat.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/71-seat.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/71-seat.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/71-seat.rules	1970-01-01 01:00:01.000000000 +0100
@@ -70,11 +70,11 @@
 SUBSYSTEM=="usb", ATTR{idVendor}=="17e9", ATTR{idProduct}=="401a", ATTR{product}=="mimo inc", \
                   ATTR{../idVendor}=="058f", ATTR{../idProduct}=="6254", \
                   ENV{ID_AVOID_LOOP}=="", \
-                  RUN+="/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin/udevadm trigger --parent-match=%p/.."
+                  RUN+="/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin/udevadm trigger --parent-match=%p/.."
 
 TAG=="seat", ENV{ID_PATH}=="", IMPORT{builtin}="path_id"
 TAG=="seat", ENV{ID_FOR_SEAT}=="", ENV{ID_PATH_TAG}!="", ENV{ID_FOR_SEAT}="$env{SUBSYSTEM}-$env{ID_PATH_TAG}"
 
-SUBSYSTEM=="input", ATTR{name}=="Wiebetech LLC Wiebetech", RUN+="/nix/store/kh0kk4mi6hr0cdvsc8rzd0jvr2c2vhwk-systemd-262/bin/loginctl lock-sessions"
+SUBSYSTEM=="input", ATTR{name}=="Wiebetech LLC Wiebetech", RUN+="/nix/store/4hkhxjgvcdww7ahaiwnld5klv4m7f6py-systemd-262.2/bin/loginctl lock-sessions"
 
 LABEL="seat_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/80-libinput-device-groups.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/80-libinput-device-groups.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/80-libinput-device-groups.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/80-libinput-device-groups.rules	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 ACTION=="remove", GOTO="libinput_device_group_end"
 KERNEL!="event[0-9]*", GOTO="libinput_device_group_end"
 
-ATTRS{phys}=="?*", IMPORT{program}="/nix/store/py1s1ssdr78k0v1qw294k650fvdrg7jz-libinput-1.31.3/lib/udev/libinput-device-group %S%p"
+ATTRS{phys}=="?*", IMPORT{program}="/nix/store/cbjjh37wb0scwg7mn2819cknjivw1gp8-libinput-1.31.3/lib/udev/libinput-device-group %S%p"
 
 LABEL="libinput_device_group_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/80-udisks2.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/80-udisks2.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/80-udisks2.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/80-udisks2.rules	1970-01-01 01:00:01.000000000 +0100
@@ -17,9 +17,9 @@
 #
 # TODO: file bug against mdadm(8) to have --export-prefix option that can be used with e.g. UDISKS_MD_MEMBER
 #
-SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/nix/store/lfm00fnq66xfgbn099vqckabyl5jllz6-bash-interactive-5.3p20/bin/sh -c '/nix/store/529d63i2qimadh17fqxj7p0zvkbi8dbb-mdadm-4.6/bin/mdadm --examine --export $tempnode | /nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
+SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/nix/store/f2vx9dwv62pmwpz26nsv94kq5jb7b3gp-bash-interactive-5.3p20/bin/sh -c '/nix/store/n48vfja7mq8z84z1z0am72s7vhc11sgy-mdadm-4.6/bin/mdadm --examine --export $tempnode | /nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
 
-SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/nix/store/lfm00fnq66xfgbn099vqckabyl5jllz6-bash-interactive-5.3p20/bin/sh -c '/nix/store/529d63i2qimadh17fqxj7p0zvkbi8dbb-mdadm-4.6/bin/mdadm --detail --export $tempnode | /nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_/g'"
+SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/nix/store/f2vx9dwv62pmwpz26nsv94kq5jb7b3gp-bash-interactive-5.3p20/bin/sh -c '/nix/store/n48vfja7mq8z84z1z0am72s7vhc11sgy-mdadm-4.6/bin/mdadm --detail --export $tempnode | /nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_/g'"
 
 LABEL="udisks_probe_end"
 
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/84-nm-drivers.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/84-nm-drivers.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/84-nm-drivers.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/84-nm-drivers.rules	1970-01-01 01:00:01.000000000 +0100
@@ -7,6 +7,6 @@
 # Determine ID_NET_DRIVER if there's no ID_NET_DRIVER or DRIVERS (old udev?)
 ENV{ID_NET_DRIVER}=="?*", GOTO="nm_drivers_end"
 DRIVERS=="?*", GOTO="nm_drivers_end"
-PROGRAM="/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash -c '/nix/store/pi780wawqhdq6ynm5jxw92q087igq8c2-ethtool-7.2/bin/ethtool -i $$1 |/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", ENV{ID_NET_DRIVER}="%c"
+PROGRAM="/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash -c '/nix/store/3df6sq9vydrs9s3q1r68hm06p79yf8ym-ethtool-7.2/bin/ethtool -i $$1 |/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", ENV{ID_NET_DRIVER}="%c"
 
 LABEL="nm_drivers_end"
diff -ru /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/85-tlp-rdw.rules /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/85-tlp-rdw.rules
--- /nix/store/87ffmiv5lyqg3y9ywk90c9q8i1bmm0xp-udev-rules/85-tlp-rdw.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/z33pd4gx4lm9qfhcxpmndcmx413mz8kb-udev-rules/85-tlp-rdw.rules	1970-01-01 01:00:01.000000000 +0100
@@ -6,32 +6,32 @@
 # --- Dock/undock events
 
 # ThinkPad Advanced Mini Dock (and all older models), ThinkPad UltraBase
-ACTION=="change", SUBSYSTEM=="platform", KERNEL=="dock.*", RUN+="/nix/store/84fhbih277x9y7rp2188sm0ydmxm8ysd-tlp-1.10.2/lib/udev/tlp-rdw-udev %p dock"
+ACTION=="change", SUBSYSTEM=="platform", KERNEL=="dock.*", RUN+="/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/lib/udev/tlp-rdw-udev %p dock"
 
 # ThinkPad Mini Dock (Plus) Series 3
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/100a/*", RUN+="/nix/store/84fhbih277x9y7rp2188sm0ydmxm8ysd-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/100a/*", RUN+="/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad Pro Dock [P/N 40A1]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1012/*", RUN+="/nix/store/84fhbih277x9y7rp2188sm0ydmxm8ysd-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1012/*", RUN+="/nix/store/q2wnwrn0lawqw5whlckipk2xwmha1nd9-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad Ultra Dock [P/N 40A2]
… 135 more lines
```
