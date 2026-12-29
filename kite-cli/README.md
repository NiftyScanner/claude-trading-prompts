**Video: [Zerodha Kite CLI Windows Setup: "kite not recognized"?](https://youtu.be/7BoTFY8krjw)** (in Hinglish)

# Copy the commands: Kite CLI

- [1. Install](#1-install)
- [2. Check it](#2-check-it)
- [3. Find a contract, no login](#3-find-a-contract-no-login)
- [4. Log in and open the screen](#4-log-in-and-open-the-screen)
- [5. Old NIFTY prices](#5-old-nifty-prices)
- [6. Charges before an order](#6-charges-before-an-order)
- [7. Dry run](#7-dry-run)
- [8. Log out](#8-log-out)

This page has commands, not prompts: you type them in a window, not in Claude. Kite CLI connects to your real Zerodha account. For learning only, not advice.

**Which window?** Only steps 1 and 2 differ. From step 3 on, the `kite` commands are the same in PowerShell, Command Prompt and Mac Terminal.

## 1. Install

PowerShell (64-bit Windows, x86_64):

```powershell
irm https://raw.githubusercontent.com/zerodha/kite-cli/main/scripts/install.ps1 | iex
```

Command Prompt: the official guide has no command for it. Use PowerShell for this step.

Mac Terminal, also Linux ([official guide](https://github.com/zerodha/kite-cli#installation)):

```bash
curl -fsSL https://raw.githubusercontent.com/zerodha/kite-cli/main/scripts/install.sh | sh
```

Or, if you have Homebrew (a free app installer for Mac):

```bash
brew install zerodha/tap/kite
```

## 2. Check it

**Close the window and open a new one first.** An old window may still say `kite` is not recognized. On a Mac, if it says `command not found`, run the extra line that the installer printed at its end, then open a new window.

The same in all three windows:

```text
kite --version
kite doctor
```

Where is it installed?

PowerShell:

```powershell
Get-Command kite
```

Command Prompt: use PowerShell for this one.

Mac Terminal:

```bash
command -v kite
```

## 3. Find a contract, no login

```text
kite market search "NIFTY 26000 CE"
```

26000 is only an example. If nothing comes, try another strike price.

## 4. Log in and open the screen

```text
kite
```

Kite asks for your user ID, password and a login code. Type them only in this window, on your own computer. Never give a password, a code or a token to anyone, or to a chat.

| Key | What opens |
|---|---|
| 1 | Overview |
| 2 | Trading (chart and watchlist) |
| 3 | Portfolio |
| 4 | Option Chain |
| 5 | Orders |
| 6 | IPO & Bids |
| ? | Help |
| T | Theme |
| q | Leave |

**Careful:** inside this screen, Enter or `y` on an order review can send a real order.

## 5. Old NIFTY prices

After login. This shows the daily prices of October 2026.

```text
kite market resolve "NSE:NIFTY 50"
kite historical candles --instrument-token 256265 --interval day --from "2026-10-01 00:00:00" --to "2026-10-30 23:59:59"
```

## 6. Charges before an order

After login. This only estimates the charges. It does not send an order.

First save this text as `charges.json` in the folder where your window is open. In Notepad choose **Save as type: All files**. Put the symbol you found in step 3 in place of `TRADINGSYMBOL`.

```json
[{"order_id":"1","exchange":"NFO","tradingsymbol":"TRADINGSYMBOL","transaction_type":"BUY","variety":"regular","product":"NRML","order_type":"LIMIT","quantity":65,"average_price":100}]
```

Then:

```text
kite margins charges --file charges.json
```

65 units and Rs 100 are only examples.

## 7. Dry run

A preview of the same example order. Keep `--dry-run` at the end. **Never add `--confirm`: that word sends a real order.**

```text
kite orders place --exchange NFO --tradingsymbol TRADINGSYMBOL --transaction-type BUY --order-type LIMIT --quantity 65 --product NRML --price 100 --dry-run
```

## 8. Log out

```text
kite auth logout
kite doctor
```

All commands: `kite --help`

## Good to know

- The video uses version 0.3.0 on Windows. The install command gets the newest version, so your screen can look different.
- We did not test the Mac commands. The install lines and `command -v kite` come from Zerodha's guide.
- Kite CLI is made by Zerodha: [official page](https://github.com/zerodha/kite-cli). We are not connected with Zerodha.

[Back to the main page: prompts of all our Claude videos](../README.md)
