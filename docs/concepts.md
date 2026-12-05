# Concepts

Short notes on the ideas this lab exercises, in my own words.

## Deployment modes

In ArubaOS 8 a controller is deployed in one of these ways:

- **Mobility Master (MM)**: a central management layer that holds the configuration and licensing for many controllers. It can run as a virtual or hardware appliance.
- **Mobility Controller (MC)**: a controller that terminates APs and forwards user traffic. It takes its configuration from a Mobility Master.
- **Standalone controller**: a single controller managed on its own with no Mobility Master. This is what the lab builds, and the setup dialog asks for the `standalone` role.

Older ArubaOS 6 deployments used the terms master and local controller, and a standalone controller's dashboard may still show the deployment as `Master`, as in the screenshot. The 7000 series is also sold as a compact branch controller platform.

## Power

The 7005's data sheet lists a maximum power consumption of 16.6 W (with USB attached). It takes its power either from PoE or from a 12 V, 30 W adapter. The controller is a PoE **powered device** on port 0.

## PoE standards

| Standard | Name | Power at the source | Power at the device |
|----------|------|---------------------|---------------------|
| 802.3af | PoE | up to 15.4 W | up to 12.95 W |
| 802.3at | PoE+ | up to 30 W | up to 25.5 W |

The 7005 is normally powered from an 802.3at (PoE+) source. A single 7005 therefore fits comfortably within what the switch port provides.

## Can an access point plug straight into the 7005?

Physically yes, but the 7005 cannot power it. Only port 0 handles PoE and it is an input. Ports 1 to 3 are non-PoE. An AP on a 7005 port needs its own power (a PoE injector, a PoE switch in between, or a power adapter). Larger models such as the 7008 and 7010 are PoE sources and can power APs directly.

## Throughput

For the 7005 the data sheet lists:

| Measure | Value |
|---------|-------|
| Firewall throughput | 2 Gbps |
| Wired bridged throughput | 4 Gbps |
| Encrypted throughput, 3DES | 1.2 Gbps |
| Encrypted throughput, AES-CBC-256 | 1.3 Gbps |

The AES-CCM figure differs between data sheet revisions, so check the current sheet for it. The 4 Gbps and 8 Gbps firewall figures belong to the larger 7010, 7024 and 7030 models. Capacity limits for the 7005 are 16 APs and 1,024 clients.

## Mobility Master versus Mobility Controller

| | Mobility Master | Mobility Controller |
|---|---|---|
| Role | Management and control plane | AP termination and data plane |
| Configuration | Holds it centrally and pushes it down | Receives it from the Master |
| Typical functions | Global licensing, clustering, live upgrade, RF optimisation, monitoring | Firewalling, client handling, traffic forwarding |
| Count | One (or a redundant pair) | One or many |
