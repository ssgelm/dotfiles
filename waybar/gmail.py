#!/usr/bin/python3 -I
"""Unread inbox count from Gmail for waybar.

Uses IMAP with an app password kept in the login keyring. To set it up, create
one at https://myaccount.google.com/apppasswords, then run this and paste it:

    secret-tool store --label="Waybar Gmail" service waybar-gmail account YOU@gmail.com
"""
import imaplib
import json
import re
import subprocess


def credentials():
    # The attributes and the secret can go to different streams, so merge them
    out = subprocess.run(["secret-tool", "search", "service", "waybar-gmail"],
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=10).stdout
    account = re.search(r"^attribute\.account = (.+)$", out, re.M)
    secret = re.search(r"^secret = (.+)$", out, re.M)
    if not (account and secret):
        raise LookupError("not set up, see gmail.py")
    return account[1].strip(), secret[1].replace(" ", "")


def unread():
    account, password = credentials()
    with imaplib.IMAP4_SSL("imap.gmail.com", timeout=15) as imap:
        imap.login(account, password)
        _, data = imap.status("INBOX", "(UNSEEN)")
    return int(re.search(rb"UNSEEN (\d+)", data[0])[1])


try:
    count = unread()
    out = {"text": str(count), "tooltip": f"{count} unread", "class": "unread" if count else "read"}
except FileNotFoundError:
    out = {"text": "?", "tooltip": "Gmail: secret-tool is not installed", "class": "error"}
except LookupError as e:
    out = {"text": "?", "tooltip": f"Gmail: {e}", "class": "error"}
except imaplib.IMAP4.error:
    out = {"text": "?", "tooltip": "Gmail: login failed", "class": "error"}
except Exception as e:
    out = {"text": "?", "tooltip": f"Gmail unavailable ({type(e).__name__})", "class": "error"}
print(json.dumps(out))
