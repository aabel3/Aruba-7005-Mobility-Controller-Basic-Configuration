# Topology

![Topology](images/topology.svg)

## Devices and ports

| Device | Port | Connects to | Purpose |
|--------|------|-------------|---------|
| PoE switch (Aruba 2530) | any PoE port | controller port 0 | Powers the controller over Ethernet |
| Aruba 7005 | port 0 (orange) | switch | PoE powered-device input |
| Aruba 7005 | port 1 | PC NIC | Data and web GUI access |
| Aruba 7005 | console | PC | CLI over serial (PuTTY) |
| PC | NIC | controller port 1 | Management host, `172.16.0.6/24` |

## Addressing

| Item | Value |
|------|-------|
| Controller VLAN | 1 |
| Controller VLAN port | `GE 0/0/0` (access) |
| Controller address | `172.16.0.1/24` |
| PC address | `172.16.0.6/24` |
| Default gateway | none (single isolated subnet) |

The 7005 has four gigabit Ethernet ports (0 to 3). Only port 0 accepts PoE. Ports 1 to 3 are ordinary non-PoE ports.
