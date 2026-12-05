# Setup

Values come from [../configs/controller-settings.txt](../configs/controller-settings.txt). Replace every `CHANGE_ME_*` placeholder with your own value.

## 1. Cabling

1. Connect a straight-through cable from any port on the PoE switch to **port 0** on the controller. Port 0 (orange label) is the only PoE powered-device port. Do not use ports 1 to 3 for power.
2. Connect the PC's NIC to **port 1** with a second straight-through cable.
3. Connect the console cable from the PC to the controller's console port. Never plug the console port into a switch or PoE source.

## 2. Open the console

Start PuTTY, choose **Serial**, enter the COM port of the console adapter and connect. The serial settings are the usual 9600 baud, 8 data bits, no parity, 1 stop bit and no flow control. Wait for the boot to finish and for the login prompt ([screenshot 03](../screenshots/03-controller-boot.png) shows a finished boot).

## 3. Reset to factory settings if needed

If the controller already has a configuration, log in with the factory-default admin login and wipe it:

```
(controller) #write erase
```

Reload when asked and wait for the setup dialog.

## 4. Run the setup dialog

Choose the **full manual setup** (standalone, no Mobility Master) and answer the prompts. See [screenshot 02](../screenshots/02-cli-setup-wizard.png).

| Prompt | Answer |
|--------|--------|
| System name | `CHANGE_ME_SYSTEM_NAME` |
| Switch role | `standalone` |
| Controller VLAN ID | `1` |
| Controller VLAN port | `GE 0/0/0` |
| Controller VLAN port mode | `access` |
| VLAN interface IP address | `172.16.0.1` |
| VLAN interface subnet mask | `255.255.255.0` |
| IP default gateway | leave empty |
| Configure IPv6 on vlan | `n` |
| Country code | `ca`, confirm `y` |
| IANA time zone | `America/Los_Angeles` |
| Time and date | accept the defaults or enter your own |
| Admin password | `CHANGE_ME_STRONG_PASSWORD` (typed twice) |

Review the summary and answer `yes` to accept. The controller restarts and the green status LED blinks while it does.

## 5. Check from the CLI

Log in as `admin` and run:

```
show ip interface brief
show controller-ip
show clock
show vlan
```

Expected output is in [verification.md](verification.md).

## 6. Reach the web GUI

1. Give the PC's NIC a static address in the same subnet, for example `172.16.0.6/255.255.255.0`.
2. Browse to `https://172.16.0.1:4343` and accept the certificate warning.
3. Log in as `admin`.
4. Open **Dashboard → Controller** and note the MAC range, system time, software version and deployment. Then open the **Events** tab ([screenshot 08](../screenshots/08-gui-controller-info-events.png)).

Continue with [verification.md](verification.md).
