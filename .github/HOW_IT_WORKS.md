## How does it work?

How Feather works is a bit complicated, with having multiple ways to install, app management, tweaks, etc. However, I'll point out how the important features work here.

To start off, we need a validly signed IPA. We can achieve this with Zsign, using a provided IPA using a `.p12` and `.mobileprovision` pair.

#### Install (Local Server)

- Feather serves the installation page, manifest, app images, and IPA from an embedded HTTP server bound to the local network.
- No external plist service or SSL certificate host is used. iOS may reject OTA installation over HTTP; use the paired-device method if that occurs.

#### Install (Local Pairing)

- Establish a heartbeat with a TCP provider (the app will need this for later).
  - For it to be successful, we need a pairing file from [PlumeImpactor](https://github.com/khcrysalis/Impactor?tab=readme-ov-file#pairing-file) and a [VPN](https://apps.apple.com/us/app/localdevvpn/id6755608044).
- Once we have these and the connection was successfully established, we can move on to the installation part.
  - Before installing, we need to check for the connection to the socket that has been created, routed to `10.7.0.1`, if this succeeds we're ready.
- When preparing for installation, we need to establish another connection but for `AFC` using the TCP provider.
- Once the connection was established we need to created a staging directory to `/PublicStaging/` and upload our IPA there.
- Then, using our connection to `AFC` we can command it to install that IPA directly. Similar to `ideviceinstaller`, but fully on your phone.

Feather signs apps locally using imported certificate and provisioning-profile files. It does not request or upload Apple ID credentials. The pairing record must be imported from a host that paired with the device; signing into an Apple account does not generate a device pairing record. A VPN and pairing file are required for direct paired-device installation.