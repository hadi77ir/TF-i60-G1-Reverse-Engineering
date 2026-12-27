# Dumping the firmware

## Initial Recon Results

Once you're inside the shell, you will notice the `#` prompt, meaning you have root access on this device.

After checking the contents of `/bin` and `/dev`, you will notice the `mtdX` devices, `nanddump` program, `curl` and `lighttpd`.

```
# ls /bin
UDPserver           ethtool             libpng-config       rmmod
acpid               fbsplash            libpng16-config     route
alsactl             fgrep               lighttpd            scriptreplay
alsaloop            flash               ln                  sed
alsaucm             flash_erase         login               setserial
amixer              flash_eraseall      lrz                 sh
aplay               flash_test          ls                  sleep
apm                 fsync               lsmod               speaker-test
apmd                gdmmon              lsz                 strace
arecord             getopt              lzop                stty
arp                 getty               makemime            sync
base64              gpioctrl            man                 sysctl
bash                gpioutil            mii-tool            syslogd
blkid               grep                mkdir               tar
blockdev            gunzip              mkdosfs             tc
bmon                gzip                mke2fs              tcpdump
bmon_cli            halt                mkfs.ext2           touch
bootchartd          hostname            mkfs.vfat           tunctl
busybox             hotplug             mknod               ubiattach
cat                 httpcli             mode-change         ubidetach
chgrp               ifconfig            modinfo             ubiformat
chmod               ifdown              modprobe            ubimkvol
chown               ifup                more                ubirename
cm-man.sh           init                mount               ubirmvol
conntrack           insmod              mpstat              ubirsvol
conspy              ionice              mv                  ubiupdatevol
cotra               iostat              nanddump            ucfg
cp                  ip                  nandwrite           ucfgd
cpu                 ip6tables           netstat             udhcpc
curl                ip6tables-restore   npd6                ugserver
date                ip6tables-save      pidof               umount
dd                  iperf               ping                uname
devmem              iperf2              ping6               usb-device-ueventd
df                  iperf3              poweroff            usleep
dhcp6s              iptables            ps                  vconfig
dhcpcd              iptables-restore    pwd                 vi
dhcpd               iptables-save       radvd               watchdog
dmesg               iwcontrol           reboot              web-man.sh
dnsdomainname       iwpriv              reformime           webs
dnsmasq             kern                rev                 wscd
echo                kill                rm                  zcat
egrep               klogd               rmdir

# ls /dev
console     mtd5        mtdr6       ptyq9       ptysc       ttyp6       ttyr9
crash       mtd6        mtdr7       ptyqa       ptysd       ttyp7       ttyra
fb          mtd7        mtdr8       ptyqb       ptyse       ttyp8       ttyrb
fb0         mtd8        mtdr9       ptyqc       ptysf       ttyp9       ttyrc
gdmkern     mtd9        null        ptyqd       ram0        ttypa       ttyrd
ghif0       mtdblock0   pcmdev      ptyqe       ram1        ttypb       ttyre
ghif1       mtdblock1   pmdev       ptyqf       ram2        ttypc       ttyrf
glif0       mtdblock10  ppp         ptyr0       ram3        ttypd       ttys0
glif1       mtdblock11  ptmx        ptyr1       random      ttype       ttys1
gpiodev     mtdblock12  pts         ptyr2       rif         ttypf       ttys2
hda         mtdblock13  ptyp0       ptyr3       sda         ttyq0       ttys3
hda1        mtdblock14  ptyp1       ptyr4       sda1        ttyq1       ttys4
hda2        mtdblock15  ptyp2       ptyr5       sda2        ttyq2       ttys5
hda3        mtdblock16  ptyp3       ptyr6       sda3        ttyq3       ttys6
hda4        mtdblock2   ptyp4       ptyr7       sda4        ttyq4       ttys7
i2c-0       mtdblock3   ptyp5       ptyr8       sflash      ttyq5       ttys8
kmem        mtdblock4   ptyp6       ptyr9       slic        ttyq6       ttys9
log         mtdblock5   ptyp7       ptyra       snd         ttyq7       ttysa
mem         mtdblock6   ptyp8       ptyrb       tty         ttyq8       ttysb
mixer0      mtdblock7   ptyp9       ptyrc       ttyGS0      ttyq9       ttysc
mmcblk0     mtdblock8   ptypa       ptyrd       ttyGS1      ttyqa       ttysd
mmcblk0p1   mtdblock9   ptypb       ptyre       ttyIPC0     ttyqb       ttyse
mmcblk0p2   mtdr0       ptypc       ptyrf       ttyIPC1     ttyqc       ttysf
mtd0        mtdr1       ptypd       ptys0       ttyIPC2     ttyqd       ubi1
mtd1        mtdr10      ptype       ptys1       ttyIPC3     ttyqe       ubi_ctrl
mtd10       mtdr11      ptypf       ptys2       ttyS0       ttyqf       urandom
mtd11       mtdr12      ptyq0       ptys3       ttyS1       ttyr0       usb0
mtd12       mtdr13      ptyq1       ptys4       ttyS2       ttyr1       usb1
mtd13       mtdr14      ptyq2       ptys5       ttyS3       ttyr2       usb2
mtd14       mtdr15      ptyq3       ptys6       ttyp0       ttyr3       usb3
mtd15       mtdr16      ptyq4       ptys7       ttyp1       ttyr4       usim
mtd16       mtdr2       ptyq5       ptys8       ttyp2       ttyr5       zero
mtd2        mtdr3       ptyq6       ptys9       ttyp3       ttyr6
mtd3        mtdr4       ptyq7       ptysa       ttyp4       ttyr7
mtd4        mtdr5       ptyq8       ptysb       ttyp5       ttyr8
```

At this point, you would definitely want to check out `/proc/mtd` to see the partitions on the NAND chip.

```
# cat /proc/mtd
dev:    size   erasesize  name
mtd0: 00080000 00020000 "u-boot"
mtd1: 00080000 00020000 "env"
mtd2: 00100000 00020000 "lte1nv"
mtd3: 00100000 00020000 "lte2nv"
mtd4: 00100000 00020000 "wmnv"
mtd5: 00100000 00020000 "cmnnv"
mtd6: 00100000 00020000 "cmnnv2"
mtd7: 00400000 00020000 "rev1"
mtd8: 00400000 00020000 "linux"
mtd9: 00400000 00020000 "linux2"
mtd10: 01e00000 00020000 "rootfs"
mtd11: 01e00000 00020000 "rootfs2"
mtd12: 00500000 00020000 "tk"
mtd13: 00500000 00020000 "tk2"
mtd14: 02300000 00020000 "update"
```

Now we know that from 17 MTD blocks, 15 are registered and allocated. So we need to dump 15 partitions.

## Lighttpd, the easy way

I used lighttpd and mod_cgi as the easiest way that lets me pull any file. The flow is simple: Just type/copy the following into telnet:

```
mkdir /tmp/www
cat > /tmp/www/dump.cgi <<'EOF'
#!/bin/sh
printf 'Status: 200 OK\r\n'
printf 'Content-Type: application/octet-stream\r\n\r\n'
exec cat "/dev/$QUERY_STRING"
EOF
chmod +x /tmp/www/dump.cgi
cat > /tmp/lighttpd.conf <<'EOF'
server.modules = ("mod_cgi")
server.module-dir = "/lib"
server.document-root = "/tmp/www"
server.bind = "<place your modem ip here>"
server.port = 8080
server.errorlog = "/tmp/lighttpd-error.log"
server.upload-dirs = ("/tmp")
cgi.assign = (".cgi" => "/bin/sh")
server.event-handler = "poll"
EOF
lighttpd -f /tmp/lighttpd.conf -m /lib/ -D
```

Then you would use browser or curl to download each partition:

```
http://<MODEM IP>:8080/dump.cgi?mtd0
http://<MODEM IP>:8080/dump.cgi?mtd1
...
```

or you can use this script to make your life easier:

```
IP=192.168.N.N bash dump_partitions.sh
```

