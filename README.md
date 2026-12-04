# STAR FAMILY GUARDIAN

Arabic-first family digital-safety dashboard for parent-managed devices.

## Version 1

- Node.js native HTTP server (no external npm dependencies)
- Parent dashboard for device inventory and network activity
- Optional AdGuard Home DNS query integration
- Local and Linux deployment examples
- Arabic installation and operational guide in [README_AR.md](README_AR.md)
- Version 2 implementation roadmap in [ROADMAP_V2_AR.md](ROADMAP_V2_AR.md)

## Privacy and scope

This project is for transparent parental supervision of devices and networks managed by the parent. It records network metadata such as DNS queries; it does not decrypt HTTPS, intercept private messages, or capture private media. Apple Screen Time / Family Sharing setup must be performed through Apple's supported family controls. DNS data may be incomplete when VPN, Private Relay, or encrypted DNS is in use.

## Quick start

```bash
cp .env.example .env
npm run setup -- 'REPLACE-WITH-A-STRONG-PASSWORD'
npm start
```

Open `http://localhost:3080`.

See [README_AR.md](README_AR.md) for the complete Arabic setup guide.

## Security

- Never commit `.env`, secrets, tokens, backups, or real family activity logs.
- Use a private network overlay (for example, Tailscale) for remote administration.
- Do not expose the admin dashboard directly to the public internet.
- Use clear, age-appropriate disclosure and lawful parental controls.

## License

All rights reserved unless a license is added by the repository owner.
