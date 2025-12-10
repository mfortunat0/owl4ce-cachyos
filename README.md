# 🗡️ Owl4ce Dotfiles Theme Automatic Installer

This repository contains a **Shell script** that automates the
installation of the theme from the official Owl4ce dotfiles.

⚠️ **Important:**\
This installer was **created and tested exclusively for the CachyOS
Linux distribution**.\
Using it on other distributions may result in errors or incomplete
setup.

➡️ **Original theme repository:** https://github.com/owl4ce/dotfiles\
➡️ **Theme preview:**\
![Preview](https://i.imgur.com/7pWg4vR.jpg)

The goal is to simplify the setup process by automatically applying the
needed dotfiles and configuring the environment to match the appearance
shown in the preview.

---

## ✨ Features

- Automatic download of the theme files\
- Dotfiles installation\
- Setup of required dependencies (specific to CachyOS)\
- Optional environment adjustments (fonts, icons, compositor, etc.)\
- Simple, fast, and interactive installation process

---

## 📦 Requirements

Before running the script, ensure that:

- You are running **CachyOS** (the script is built for its structure
  and package manager)\
- `git` is installed\
- You have execution permission for scripts (`chmod +x`)\
- Your WM/DE supports the theme (i3, Polybar, Rofi, etc., as in the
  original)

---

## 🚀 How to Use

Clone this repository:

```bash
git clone https://github.com/mfortunat0/owl4ce-cachyos.git
```

Enter the project directory:

```bash
cd owl4ce-cachyos
```

Make the script executable:

```bash
chmod +x install.sh
```

Run the installer:

```bash
./install.sh
```

---

## 🖼️ Theme Preview

![Preview](https://i.imgur.com/7pWg4vR.jpg)

---

## 🛠️ Repository Contents

- `install.sh` --- Main installation script\
- Dotfiles and configuration files required to apply the theme\
- Optional customization instructions

---

## ⚠️ Warning

This script **overwrites configuration files**, including:

- `~/.config/*`\
- User dotfiles in your home directory

It is strongly recommended to create a backup before running the
installer:

```bash
cp -r ~/.config ~/.config_backup
```

---

## 📄 License

This project follows the same license model as the original
Owl4ce/dotfiles repository.\
Please refer to the author's repository for details.
