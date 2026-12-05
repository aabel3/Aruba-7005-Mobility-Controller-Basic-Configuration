# Aruba 7005 Mobility Controller: Basic Configuration

A hands-on **wireless networking** lab that sets up an **Aruba 7005 Mobility Controller** on real hardware. The controller is powered over **PoE** from an Aruba 2530 switch, configured once from the **CLI** through the console port (a full manual setup as a **standalone** controller) and then checked through the **web GUI**. Results are confirmed with four `show` commands and the controller's dashboard.

![Controller](https://img.shields.io/badge/Controller-Aruba%207005-FF8300)
![OS](https://img.shields.io/badge/ArubaOS-8.x-01A982)
![Access](https://img.shields.io/badge/Access-Console%20%7C%20CLI%20%7C%20Web%20GUI-1565C0)

**Last updated:** July 13, 2026

---

## 📚 Project Objectives

- Power the Aruba 7005 from a PoE switch and connect it to a PC for management and console access
- Reach the controller's CLI with PuTTY over the console port
- Run the setup dialog as a **standalone** controller: system name, VLAN 1 address, country, time zone and admin password
- Confirm the result with `show ip interface brief`, `show controller-ip`, `show clock` and `show vlan`
- Log in to the web GUI at the controller's address and read the controller information and event log
- Understand the surrounding concepts: deployment modes, PoE standards, controller throughput and Mobility Master versus Mobility Controller

---

## 🗺️ Network Topology

[![Network diagram](screenshots/01-network-diagram.png)](screenshots/01-network-diagram.png)

---

## 📂 Repository Layout

```
Aruba-7005-Mobility-Controller-Basic-Configuration/
├── README.md
├── .gitignore
├── configs/
│   └── controller-settings.txt     # setup answers and addressing, secrets as placeholders
├── docs/
│   ├── images/topology.svg
│   ├── setup.md                    # step-by-step build (CLI and GUI)
│   ├── topology.md                 # cabling, ports and addressing
│   ├── concepts.md                 # modes, PoE, throughput, MM versus MC
│   ├── verification.md             # checks, expected output and evidence
│   └── troubleshooting.md
├── scripts/
│   └── verify-controller.sh        # ping and web check from the PC
└── screenshots/                    # 8 numbered screenshots (sensitive fields redacted)
```

---

## 🧰 Requirements

- 1 Aruba 7005 controller (ArubaOS 8.x, 8.3.0.9 shown)
- 1 PoE switch to power it (an Aruba 2530 was used)
- 1 PC with a NIC and a serial or USB console adapter
- 1 console cable and 2 straight-through Ethernet cables (one for power, one for data)
- PuTTY (or any terminal program) and a web browser

---

## ⚙️ Setup

The full walkthrough is in [docs/setup.md](docs/setup.md). In short:

1. Plug an Ethernet cable from the switch into **port 0** (the only PoE port) to power the controller. Connect the PC's NIC to **port 1** and the console cable to the console port.
2. Open PuTTY on the console COM port and wait for the boot to finish.
3. If the controller is not at factory settings, wipe it with `write erase` and reload.
4. Run the setup dialog: standalone role, VLAN 1 on `GE 0/0/0` in access mode, address `172.16.0.1/24`, country, time zone, admin password. Accept to restart.
5. Log in after the restart and run the four `show` commands.
6. Give the PC an address in the same subnet (for example `172.16.0.6/24`), browse to the controller and read the **Controller** page and its **Events** tab.

---

## 🖥️ Configuration

The complete list is in [configs/controller-settings.txt](configs/controller-settings.txt).

### Setup dialog answers

| Prompt | Answer |
|--------|--------|
| System name | `CHANGE_ME_SYSTEM_NAME` |
| Switch role | `standalone` |
| Controller VLAN ID | `1` |
| Controller VLAN port | `GE 0/0/0` |
| VLAN port mode | `access` |
| VLAN interface IP / mask | `172.16.0.1` / `255.255.255.0` |
| Default gateway | none |
| IPv6 on the VLAN | `no` |
| Country code | `CA` |
| Time zone | `America/Los_Angeles` |
| Admin password | `CHANGE_ME_STRONG_PASSWORD` |

### Addressing

| Device | Address |
|--------|---------|
| Aruba 7005, VLAN 1 | `172.16.0.1/24` |
| PC NIC | `172.16.0.6/24` (any free address in the subnet) |

---

## ✅ Usage & Verification

Details and expected output are in [docs/verification.md](docs/verification.md).

```
(controller) [mynode] #show ip interface brief
Interface     IP Address / IP Netmask      Admin   Protocol
vlan 1        172.16.0.1 / 255.255.255.0   up      up
loopback      unassigned / unassigned      up      up

(controller) [mynode] #show controller-ip
Switch IP Address: 172.16.0.1
Switch IP is configured to be Vlan Interface: 1

(controller) [mynode] #show vlan
VLAN  Description  Ports               AAA Profile  Option-82
1     Default      GE0/0/0-0/3 Pc0-7   N/A          Disabled
```

Or run the helper from the PC:

```bash
./scripts/verify-controller.sh 172.16.0.1
```

On the GUI **Controller** page the model shows `Aruba7005`, the software `8.3.0.9`, the deployment `Master` and the IP `172.16.0.1`.

---

## 🔍 How It Works

1. The 7005 has no power button. Port 0 is a **PoE powered-device** port, so the switch powers it through the cable.
2. The console port gives out-of-band CLI access before any network address exists.
3. The setup dialog creates VLAN 1, places port `GE 0/0/0` in it and gives the VLAN interface its address. The controller restarts to apply it.
4. After the restart the controller answers on `172.16.0.1`. A PC in the same subnet reaches the web GUI over HTTPS on port 4343.
5. The standalone role means no Mobility Master is needed. The controller manages itself.

More background is in [docs/concepts.md](docs/concepts.md).

---

## 🖼️ Screenshots

| # | Screenshot | File |
|---|------------|------|
| 1 | Network diagram | [01-network-diagram.png](screenshots/01-network-diagram.png) |
| 2 | CLI setup dialog (standalone, VLAN 1, country, time zone) | [02-cli-setup-wizard.png](screenshots/02-cli-setup-wizard.png) |
| 3 | Controller boot after the restart | [03-controller-boot.png](screenshots/03-controller-boot.png) |
| 4 | `show ip interface brief` | [04-show-ip-interface-brief.png](screenshots/04-show-ip-interface-brief.png) |
| 5 | `show controller-ip` | [05-show-controller-ip.png](screenshots/05-show-controller-ip.png) |
| 6 | `show clock` | [06-show-clock.png](screenshots/06-show-clock.png) |
| 7 | `show vlan` | [07-show-vlan.png](screenshots/07-show-vlan.png) |
| 8 | GUI Controller page and Events tab | [08-gui-controller-info-events.png](screenshots/08-gui-controller-info-events.png) |

Sensitive fields (the system name, serial number and MAC addresses) are blacked out.

---

## 🔐 Security Notes

- Change the factory-default admin login at first setup and use a strong password.
- The system name and admin password in this repository are placeholders.
- The GUI uses a self-signed certificate, so browsers show "Not secure". Install a trusted certificate in a real deployment.
- Keep the management VLAN and the controller's web interface reachable only from trusted hosts.
- Never connect the console port to an Ethernet switch or a PoE source. It can damage the controller.

---

## 📖 References

- Aruba 7000 Series Mobility Controllers data sheet
- Aruba: connecting and configuring campus APs (ArubaOS 8 documentation)
- Understanding IEEE 802.3af, 802.3at and 802.3bt PoE
