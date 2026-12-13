# `tailscale` — Remote SSH Access to Walkie

Tailscale creates an encrypted WireGuard mesh VPN so laptops can SSH into Walkie across campus Wi-Fi, hotspots, or home networks without configuring routers.

*(Install steps and plan limits verified against `tailscale.com` documentation for Ubuntu 24.04 `noble`.)*

## Install on Ubuntu 24.04 LTS

```bash
curl -fsSL https://pkgs.tailscale.com/stable/ubuntu/noble.noarmor.gpg | sudo tee /usr/share/keyrings/tailscale-archive-keyring.gpg >/dev/null
echo "deb [signed-by=/usr/share/keyrings/tailscale-archive-keyring.gpg] https://pkgs.tailscale.com/stable/ubuntu noble main" | sudo tee /etc/apt/sources.list.d/tailscale.list
sudo apt update
sudo apt install -y tailscale
sudo tailscale up
```

## Everyday Commands

```bash
tailscale status            # List devices and 100.x IPs in your Tailnet
tailscale ip -4             # Print this machine's Tailscale IPv4 address
ssh walkie@walkie-robot     # Connect via MagicDNS hostname
```

## Team Admin Note: Free Plan User Limit

Tailscale's Free (Personal) plan permits up to **6 users** in a single Tailnet. For larger sub-teams:
- Use **Node Sharing** (each member creates their own free Tailscale account and accepts a share link to the Walkie machine), or
- Use a team/org plan with ACL tags.
