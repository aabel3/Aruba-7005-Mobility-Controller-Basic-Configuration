# Verification

## Checklist

| # | Check | Where | Expected | Evidence |
|---|-------|-------|----------|----------|
| 1 | VLAN interface up | `show ip interface brief` | `vlan 1` is `172.16.0.1 / 255.255.255.0`, admin `up`, protocol `up` | [04](../screenshots/04-show-ip-interface-brief.png) |
| 2 | Controller IP | `show controller-ip` | `Switch IP Address: 172.16.0.1`, configured on VLAN interface 1 | [05](../screenshots/05-show-controller-ip.png) |
| 3 | Clock and time zone | `show clock` | date and time in `PDT` | [06](../screenshots/06-show-clock.png) |
| 4 | VLAN 1 and ports | `show vlan` | VLAN 1 `Default` with `GE0/0/0-0/3` and `Pc0-7` | [07](../screenshots/07-show-vlan.png) |
| 5 | GUI reachable | `https://172.16.0.1:4343` | login page, then the dashboard | [08](../screenshots/08-gui-controller-info-events.png) |
| 6 | Controller details | Dashboard → Controller | model `Aruba7005`, software `8.3.0.9`, deployment `Master`, IP `172.16.0.1`, country `ca` | [08](../screenshots/08-gui-controller-info-events.png) |
| 7 | Events | Controller → Events | links up, VLAN 1 up, `Controller IP was changed to 172.16.0.1` | [08](../screenshots/08-gui-controller-info-events.png) |

## Expected CLI output

```
(controller) [mynode] #show ip interface brief

Interface    IP Address / IP Netmask       Admin   Protocol   VRRP-IP
vlan 1       172.16.0.1 / 255.255.255.0    up      up
loopback     unassigned / unassigned       up      up

(controller) [mynode] #show controller-ip

Switch IP Address: 172.16.0.1
Switch IP is configured to be Vlan Interface: 1
Switch IPv6 address is not configured.

(controller) [mynode] #show clock

Mon Jul 13 06:05:37 PDT 2026

(controller) [mynode] #show vlan

VLAN CONFIGURATION
VLAN  Description  Ports                AAA Profile  Option-82
1     Default      GE0/0/0-0/3 Pc0-7    N/A          Disabled
```

## Notes on the event log

The event log shows `Power supply is missing`. That is expected when the controller runs from PoE with no separate power adapter fitted. The `Link 1 is up` and `Link 2 is up` entries are Ethernet links coming up as the cables are connected.

## Helper script

From the PC, [../scripts/verify-controller.sh](../scripts/verify-controller.sh) pings the controller and checks that the GUI answers:

```bash
./scripts/verify-controller.sh 172.16.0.1
```
