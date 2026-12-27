# TF-i60 G1 Reverse Engineering

## Device Info

- **Chipset**: GCT GDM7243Q, Dual-core (1 core as Application Processor + 1 core as Baseband Processor)
- **RAM**: 128MiB (1Gbit DDR2, Elpida), 73.6MB available to Application Processor and ~54MB available to Baseband Processor

- **CPU Architecture**: ARM Cortex-A7 (`ARMv7`), revision r0p4  (`0x41` / `0xc07`).
- **Clock Speed**: 832 MHz (based on BogoMIPS and the usual ratio of 2:1 on Cortex-A7, `1652.73 ÷ 2 ≈ 826.3 MHz`).
- **Instruction Set**: Full hardware floating-point, NEON SIMD, and hardware integer division support. (`neon`, `vfpv4`, `idiva`)
- **NIC**: RTL8192ES (Ethernet through SDIO)
- **NAND**: 128MiB (`NAND device: Manufacturer ID: 0xad, Chip ID: 0xa1 (Hynix NAND 128MiB 1,8V 8-bit), 128MiB, page size: 2048, OOB size: 64`)
- **Kernel**: `Linux version 3.10.0-uc0 (openwrt@BianYi) (gcc version 4.7.3 (Buildroot 2013.08.1) ) #8 Tue Apr 19 18:05:27 CST 2022`
- **OS**: Seems to be based on OpenWRT

```
Build Info:
  date: 2022/04/19-18:04:08
  user: openwrt@BianYi
  svnr: r7640(branches/rev6833-20170801)
  pkgv: 0.64.13.0
  appv: 0.64.13.0
  src: /home/openwrt/qt_rel/gdm7243qt
Config Info:
  PRODUCT: gdm7243qt
  PLATFORM_STANDALONE
  HZ=1000
  NET_NATQ2
  NET_SCHED
  VLAN_8021Q
  RTC_TIMER
  MMC
  PM_IDLE
  PM_IDLE_DFRD_TIMER
  IPC_CACHEABLE
  HZ_PERIODIC
```

![Device](./device-front.png)

![Device](./device-bottom.jpg)

## License

Copyright (C) Mohammad Hadi Hosseinpour

CC-BY-NC-SA 4.0

