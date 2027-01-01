# MSF4KIDS

MSF4KIDS is a Bash installer for running Metasploit Framework on Android through
[Termux](https://termux.dev/). It provides an interactive menu and automates the
installation of dependencies, PostgreSQL, and Metasploit Framework.

> [!WARNING]
> Metasploit is a powerful security testing tool. Use it only on systems and
> networks that you own or are explicitly authorized to test. Unauthorized
> scanning or exploitation is illegal and may be harmful.

## Screenshot

![MSF4KIDS interactive menu running in Termux](screenshots/screenshot.jpg)

## Features

- Interactive terminal menu
- Updates Termux package sources
- Installs the `unstable-repo` package source
- Installs Metasploit build dependencies
- Configures PostgreSQL for use with Metasploit
- Downloads Metasploit Framework from Rapid7's GitHub repository
- Installs Ruby gems and project dependencies
- Reuses or replaces an existing `metasploit-framework` directory

## Requirements

- Android device
- [Termux](https://f-droid.org/packages/com.termux/) installed from F-Droid
- Internet access
- Enough free storage for the packages and framework source
- A stable Termux session; installation may take a while

Use an up-to-date Termux installation. Package behavior can vary across Android
versions and Termux releases.

## Installation

Clone this repository and start the installer:

```bash
pkg install git -y
git clone https://github.com/MrEgyptian/MSF4KIDS.git
cd MSF4KIDS
./install.sh
```

If the script is not executable, run:

```bash
bash install.sh
```

Choose **Install metasploit** from the menu and wait for the process to finish.
Do not close the Termux session while packages or gems are being installed.

## After Installation

Initialize the Metasploit database and start the console:

```bash
./msfdb init
./msfconsole
```

If the commands are not found, open a new Termux session or return to the
`metasploit-framework` directory and run them with `./`.

## Script Behavior

The installer uses Termux's `pkg` package manager and also installs Ruby gems
with Bundler. It prepares PostgreSQL under the Termux prefix, downloads
Metasploit Framework from GitHub, and attempts to add the current working
directory to `PATH`.

If `metasploit-framework` already exists, the script asks whether to keep it or
remove and re-download it.

## Troubleshooting

- Run `pkg update -y && pkg upgrade -y`, then try the installer again.
- Check that the device has enough free storage and network access.
- Review the latest Termux output for the first package or build command that
  failed.
- Keep Android battery optimization and Termux background restrictions in mind
  if a session is stopped while packages are installing.
- PostgreSQL or Ruby package errors may require a fully updated Termux
  installation and a fresh shell session.

## Contributing

Bug reports, improvements, and pull requests are welcome. Before submitting a
change, test it in Termux and describe the Android/Termux environment used.

## License

This project is licensed under the [MIT License](LICENSE).
