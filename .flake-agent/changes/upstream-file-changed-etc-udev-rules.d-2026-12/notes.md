# upstream-file-changed-etc-udev-rules.d-2026-12

Upstream-only: the new lock alone changed this; the config and the agent's edits don't explain it.

Finding: file-changed etc/udev/rules.d
Run: agent/update-2026-12-27 (2026-12-27), inputs: alacritty-theme, home-manager, mattpocock-skills, nix-index-database, nixpkgs, nvf

```diff
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/00-path.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/00-path.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/00-path.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/00-path.rules	1970-01-01 01:00:01.000000000 +0100
@@ -1 +1 @@
-ENV{PATH}="/nix/store/lyx8qxhkvrbnhwiaq0p263jjml5c7kky-udev-path/bin:/nix/store/lyx8qxhkvrbnhwiaq0p263jjml5c7kky-udev-path/sbin"
+ENV{PATH}="/nix/store/6hhmiw5adik5nx756fq9lpr7srf9f0dh-udev-path/bin:/nix/store/6hhmiw5adik5nx756fq9lpr7srf9f0dh-udev-path/sbin"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/10-dm.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/10-dm.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/10-dm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/10-dm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -61,7 +61,7 @@
 # kernel version 2.6.31. Therefore, we can use this feature with
 # kernels >= 2.6.31 only. Cookie is not decoded for remove event.
 ENV{DM_COOKIE}!="?*", GOTO="dm_no_cookie"
-IMPORT{program}="/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/dmsetup udevflags $env{DM_COOKIE}"
+IMPORT{program}="/nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/dmsetup udevflags $env{DM_COOKIE}"
 
 # Store the original flag from the cookie as DM_COOKIE_DISABLE_OTHER_RULES_FLAG
 # in the udev db. DM_UDEV_DISABLE_OTHER_RULES_FLAG will be or'd with other
@@ -131,10 +131,10 @@
 # so we also have to call dmsetup if the kernel version used
 # is in between these releases.
 TEST=="dm", ENV{DM_NAME}="$attr{dm/name}", ENV{DM_UUID}="$attr{dm/uuid}", ENV{.DM_SUSPENDED}="$attr{dm/suspended}"
-TEST!="dm", IMPORT{program}="/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o name,uuid,suspended"
+TEST!="dm", IMPORT{program}="/nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o name,uuid,suspended"
 
 ENV{.DM_SUSPENDED}=="?*", GOTO="dm_suspended_set"
-TEST=="dm", IMPORT{program}="/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o suspended"
+TEST=="dm", IMPORT{program}="/nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/dmsetup info -j %M -m %m -c --nameprefixes --noheadings --rows -o suspended"
 # dmsetup tool provides suspended state information in textual
 # form with values "Suspended"/"Active". We translate it to
 # 0/1 respectively to be consistent with sysfs values.
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/11-dm-lvm.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/11-dm-lvm.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/11-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/11-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -18,7 +18,7 @@
 ENV{DM_UUID}!="LVM-?*", GOTO="lvm_end"
 
 # Use DM name and split it up into its VG/LV/layer constituents.
-IMPORT{program}="/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/dmsetup splitname --nameprefixes --noheadings --rows $env{DM_NAME}"
+IMPORT{program}="/nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/dmsetup splitname --nameprefixes --noheadings --rows $env{DM_NAME}"
 
 # DM_SUBSYSTEM_UDEV_FLAG0 is the 'NOSCAN' flag for LVM subsystem.
 # This flag is used to temporarily disable selected rules to prevent any
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/64-btrfs.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/64-btrfs.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/64-btrfs.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/64-btrfs.rules	1970-01-01 01:00:01.000000000 +0100
@@ -12,6 +12,6 @@
 ENV{ID_BTRFS_READY}=="0", ENV{SYSTEMD_READY}="0"
 
 # reconsider pending devices in case when multidevice volume awaits
-ENV{ID_BTRFS_READY}=="1", RUN+="/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin/udevadm trigger -s block -p ID_BTRFS_READY=0"
+ENV{ID_BTRFS_READY}=="1", RUN+="/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin/udevadm trigger -s block -p ID_BTRFS_READY=0"
 
 LABEL="btrfs_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-bcache.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-bcache.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-bcache.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-bcache.rules	1970-01-01 01:00:01.000000000 +0100
@@ -18,7 +18,7 @@
 
 LABEL="bcache_backing_found"
 RUN{builtin}+="kmod load bcache"
-RUN+="/nix/store/wjs5vnkw1kxr0c76ncrmsr5sjsgz1iwi-bash-interactive-5.3p20/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register'"
+RUN+="/nix/store/iwfhqgvk71insygdpcq3585qbwz355a8-bash-interactive-5.3p20/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register'"
 LABEL="bcache_backing_end"
 
 # Cached devices: symlink
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-dm-lvm.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-dm-lvm.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-dm-lvm.rules	1970-01-01 01:00:01.000000000 +0100
@@ -85,8 +85,8 @@
 # TODO: adjust the output of vgchange -aay so that
 # it's better suited to appearing in the journal.
 
-IMPORT{program}="/nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/lvm pvscan --cache --listvg --checkcomplete --vgonline --autoactivation event --udevoutput --journal=output $env{DEVNAME}"
-ENV{LVM_VG_NAME_COMPLETE}=="?*", RUN+="/run/current-system/systemd/bin/systemd-run --no-block --property DefaultDependencies=no --unit lvm-activate-$env{LVM_VG_NAME_COMPLETE} /nix/store/2cfp3559fa6mn4zvc45dbinmmzsdj3r0-lvm2-2.03.41-bin/bin/lvm vgchange -aay --autoactivation event $env{LVM_VG_NAME_COMPLETE}"
+IMPORT{program}="/nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/lvm pvscan --cache --listvg --checkcomplete --vgonline --autoactivation event --udevoutput --journal=output $env{DEVNAME}"
+ENV{LVM_VG_NAME_COMPLETE}=="?*", RUN+="/run/current-system/systemd/bin/systemd-run --no-block --property DefaultDependencies=no --unit lvm-activate-$env{LVM_VG_NAME_COMPLETE} /nix/store/y9mp9b1rhz66kj75mapgj4v8fwih1yb2-lvm2-2.03.41-bin/bin/lvm vgchange -aay --autoactivation event $env{LVM_VG_NAME_COMPLETE}"
 GOTO="lvm_end"
 
 LABEL="lvm_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-libmtp.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-libmtp.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/69-libmtp.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/69-libmtp.rules	1970-01-01 01:00:01.000000000 +0100
@@ -35,6 +35,6 @@
 ATTR{idVendor}=="1395", ATTR{idProduct}=="0280", GOTO="libmtp_rules_end"
 
 # Autoprobe vendor-specific, communication and PTP devices
-ENV{ID_MTP_DEVICE}!="1", ENV{MTP_NO_PROBE}!="1", ENV{COLOR_MEASUREMENT_DEVICE}!="1", ENV{ID_GPHOTO}!="1", ENV{libsane_matched}!="yes", ATTR{bDeviceClass}=="00|02|06|ef|ff", PROGRAM="/nix/store/6b2k5fdhpy7w8bh1ca2qzpbysl7549y9-libmtp-1.1.23/lib/udev/mtp-probe /sys$env{DEVPATH} $attr{busnum} $attr{devnum}", RESULT=="1", SYMLINK+="libmtp-%k", ENV{ID_MTP_DEVICE}="1", ENV{ID_MEDIA_PLAYER}="1"
+ENV{ID_MTP_DEVICE}!="1", ENV{MTP_NO_PROBE}!="1", ENV{COLOR_MEASUREMENT_DEVICE}!="1", ENV{ID_GPHOTO}!="1", ENV{libsane_matched}!="yes", ATTR{bDeviceClass}=="00|02|06|ef|ff", PROGRAM="/nix/store/2blkj5d4na62lbrcirynm6b3fgkmx3is-libmtp-1.1.23/lib/udev/mtp-probe /sys$env{DEVPATH} $attr{busnum} $attr{devnum}", RESULT=="1", SYMLINK+="libmtp-%k", ENV{ID_MTP_DEVICE}="1", ENV{ID_MEDIA_PLAYER}="1"
 
 LABEL="libmtp_rules_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/70-printers.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/70-printers.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/70-printers.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/70-printers.rules	1970-01-01 01:00:01.000000000 +0100
@@ -8,4 +8,4 @@
 # 7/1/2 - device with bidirectional USB, managed by usb backend
 # 7/1/3 - device with special USB protocol, managed by hp backend
 # 7/1/4 - device with IPP over USB protocol, managed by ipp-usb daemon
-ACTION=="remove", SUBSYSTEM=="usb", ENV{INTERFACE}=="7/1/*", ENV{INTERFACE}!="7/1/4", RUN+="/nix/store/dvxhjqhv4ib30gj2s4igygjncjvh6hl6-system-config-printer-1.5.18/etc/udev/udev-configure-printer remove %p"
+ACTION=="remove", SUBSYSTEM=="usb", ENV{INTERFACE}=="7/1/*", ENV{INTERFACE}!="7/1/4", RUN+="/nix/store/ali3y90ihi8mwiyk0yhhpcj8lxvjns2z-system-config-printer-1.5.18/etc/udev/udev-configure-printer remove %p"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/71-seat.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/71-seat.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/71-seat.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/71-seat.rules	1970-01-01 01:00:01.000000000 +0100
@@ -70,11 +70,11 @@
 SUBSYSTEM=="usb", ATTR{idVendor}=="17e9", ATTR{idProduct}=="401a", ATTR{product}=="mimo inc", \
                   ATTR{../idVendor}=="058f", ATTR{../idProduct}=="6254", \
                   ENV{ID_AVOID_LOOP}=="", \
-                  RUN+="/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin/udevadm trigger --parent-match=%p/.."
+                  RUN+="/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin/udevadm trigger --parent-match=%p/.."
 
 TAG=="seat", ENV{ID_PATH}=="", IMPORT{builtin}="path_id"
 TAG=="seat", ENV{ID_FOR_SEAT}=="", ENV{ID_PATH_TAG}!="", ENV{ID_FOR_SEAT}="$env{SUBSYSTEM}-$env{ID_PATH_TAG}"
 
-SUBSYSTEM=="input", ATTR{name}=="Wiebetech LLC Wiebetech", RUN+="/nix/store/n33w496givjhnhbz9k4175n2cj6sqwaq-systemd-262.2/bin/loginctl lock-sessions"
+SUBSYSTEM=="input", ATTR{name}=="Wiebetech LLC Wiebetech", RUN+="/nix/store/rrzgjfryk45mwmf3z9cxbz79npirv1cn-systemd-262.2/bin/loginctl lock-sessions"
 
 LABEL="seat_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/80-libinput-device-groups.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/80-libinput-device-groups.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/80-libinput-device-groups.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/80-libinput-device-groups.rules	1970-01-01 01:00:01.000000000 +0100
@@ -1,6 +1,6 @@
 ACTION=="remove", GOTO="libinput_device_group_end"
 KERNEL!="event[0-9]*", GOTO="libinput_device_group_end"
 
-ATTRS{phys}=="?*", IMPORT{program}="/nix/store/6rd9n1i1sm4xhcksr838lms24yzjvz49-libinput-1.33.0/lib/udev/libinput-device-group %S%p"
+ATTRS{phys}=="?*", IMPORT{program}="/nix/store/kqdcq8iywp6pp7qg1ba0rxv2dcvpvzc9-libinput-1.33.1/lib/udev/libinput-device-group %S%p"
 
 LABEL="libinput_device_group_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/80-udisks2.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/80-udisks2.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/80-udisks2.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/80-udisks2.rules	1970-01-01 01:00:01.000000000 +0100
@@ -17,9 +17,9 @@
 #
 # TODO: file bug against mdadm(8) to have --export-prefix option that can be used with e.g. UDISKS_MD_MEMBER
 #
-SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/nix/store/wjs5vnkw1kxr0c76ncrmsr5sjsgz1iwi-bash-interactive-5.3p20/bin/sh -c '/nix/store/b8f6vkqzm2xx6vn7j53g0mdi05d6n7zg-mdadm-4.6/bin/mdadm --examine --export $tempnode | /nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
+SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/nix/store/iwfhqgvk71insygdpcq3585qbwz355a8-bash-interactive-5.3p20/bin/sh -c '/nix/store/ad30iy4xq94gj1r1sd0rwnxayi1y395k-mdadm-4.6/bin/mdadm --examine --export $tempnode | /nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
 
-SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/nix/store/wjs5vnkw1kxr0c76ncrmsr5sjsgz1iwi-bash-interactive-5.3p20/bin/sh -c '/nix/store/b8f6vkqzm2xx6vn7j53g0mdi05d6n7zg-mdadm-4.6/bin/mdadm --detail --export $tempnode | /nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_/g'"
+SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/nix/store/iwfhqgvk71insygdpcq3585qbwz355a8-bash-interactive-5.3p20/bin/sh -c '/nix/store/ad30iy4xq94gj1r1sd0rwnxayi1y395k-mdadm-4.6/bin/mdadm --detail --export $tempnode | /nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin/sed s/^MD_/UDISKS_MD_/g'"
 
 LABEL="udisks_probe_end"
 
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/84-nm-drivers.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/84-nm-drivers.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/84-nm-drivers.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/84-nm-drivers.rules	1970-01-01 01:00:01.000000000 +0100
@@ -7,6 +7,6 @@
 # Determine ID_NET_DRIVER if there's no ID_NET_DRIVER or DRIVERS (old udev?)
 ENV{ID_NET_DRIVER}=="?*", GOTO="nm_drivers_end"
 DRIVERS=="?*", GOTO="nm_drivers_end"
-PROGRAM="/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash -c '/nix/store/c5kxm4fgaxki5m39xpqxqpzd9gvqaiqa-ethtool-7.2/bin/ethtool -i $$1 |/nix/store/iii7kfaszyigq4df062cai17w6bns5rx-gnused-4.10/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", ENV{ID_NET_DRIVER}="%c"
+PROGRAM="/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash -c '/nix/store/p4m9916hrj785snbp6pgwxxyhcsxkflx-ethtool-7.2/bin/ethtool -i $$1 |/nix/store/k2nwhbv6ay80vadp4xkq3y9yxsh6hv8v-gnused-4.10/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", ENV{ID_NET_DRIVER}="%c"
 
 LABEL="nm_drivers_end"
diff -ru /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/85-tlp-rdw.rules /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/85-tlp-rdw.rules
--- /nix/store/4acjxqirg8xig0mcjhz97c8ldra8alf7-udev-rules/85-tlp-rdw.rules	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/4wyab52zjhvzkvj3k68f1rgmd1s4xgkz-udev-rules/85-tlp-rdw.rules	1970-01-01 01:00:01.000000000 +0100
@@ -6,32 +6,32 @@
 # --- Dock/undock events
 
 # ThinkPad Advanced Mini Dock (and all older models), ThinkPad UltraBase
-ACTION=="change", SUBSYSTEM=="platform", KERNEL=="dock.*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p dock"
+ACTION=="change", SUBSYSTEM=="platform", KERNEL=="dock.*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p dock"
 
 # ThinkPad Mini Dock (Plus) Series 3
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/100a/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/100a/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad Pro Dock [P/N 40A1]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1012/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1012/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad Ultra Dock [P/N 40A2]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1010/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/1010/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad OneLink Pro Dock (USB3 Gigabit LAN interface) [P/N 40X1E]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/304b/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/304f/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/304b/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/304f/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad OneLink Dock [P/N 40X1A9]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/3049/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/3049/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad OneLink Dock Plus [P/N 40A4]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/3054/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/3054/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad Pro Dock "CS18" [P/N 40AH]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/306f/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/306f/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # ThinkPad USB-C Dock Gen 2 [P/N 40AS]
-ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/a396/*", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
+ACTION=="add|remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="17ef/a396/*", RUN+="/nix/store/j5g3bb37i3nlcx6vydj6qn0bhln7d0gz-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
 
 # Thunderbolt docks
-ACTION=="add|remove", SUBSYSTEM=="thunderbolt", ENV{DEVTYPE}=="thunderbolt_device", ENV{USB4_TYPE}=="hub", RUN+="/nix/store/m8dq6iqlfs76s6fkm05i27vz8rks4rf5-tlp-1.10.2/lib/udev/tlp-rdw-udev %p usb_dock"
… 118 more lines
```
