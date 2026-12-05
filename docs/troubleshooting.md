# Troubleshooting

| Symptom | Likely cause | Fix |
|---------|--------------|-----|
| Controller does not power on | PoE cable is in port 1 to 3, or the switch port has no PoE | Use **port 0** and a PoE-enabled switch port |
| Nothing in PuTTY | Wrong COM port or settings | Check the adapter's COM number in Device Manager and use 9600 8N1, no flow control |
| Garbled text in PuTTY | Wrong baud rate | Set the speed to 9600 |
| Setup dialog does not appear | Controller already configured | Log in and run `write erase`, then reload |
| Cannot reach `172.16.0.1` | PC is in another subnet or the cable is in the wrong port | Set the PC to `172.16.0.6/24` and use **port 1** |
| Browser says "Not secure" | Self-signed certificate | Expected in a lab; continue, or install a trusted certificate |
| GUI page does not load | Wrong port | The GUI is on `https://<ip>:4343` |
| Forgot the admin password | Password was not recorded | Follow Aruba's documented password-recovery procedure from the console, or wipe the configuration and run the setup dialog again |
| `Power supply is missing` event | Running from PoE only | Expected with PoE power, no action needed |
