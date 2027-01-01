#!/usr/bin/python3 -I
"""Weather for waybar, from OpenWeatherMap at the location of the current IP.

Usage: weather.py summary|details

The API key is kept in the login keyring. To set it up, get one at
https://home.openweathermap.org/api_keys, then run this and paste it:

    secret-tool store --label="Waybar OpenWeatherMap" service waybar-openweathermap
"""
import fcntl
import json
import os
import subprocess
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

CACHE = Path(os.environ.get("XDG_RUNTIME_DIR", "/tmp")) / "waybar-weather.json"
MAX_AGE = 9 * 60  # a bit under waybar's interval, so each refresh fetches once
DIRECTIONS = "N NNE NE ENE E ESE SE SSE S SSW SW WSW W WNW NW NNW".split()
ICONS = {  # OpenWeatherMap icon code -> Font Awesome
    "01d": "\uf185", "01n": "\uf186",  # clear
    "02d": "\uf6c4", "02n": "\uf6c3",  # few clouds
    "03": "\uf0c2", "04": "\uf0c2",    # cloudy
    "09": "\uf73d", "10": "\uf740",    # showers, rain
    "11": "\uf0e7",                    # thunderstorm
    "13": "\uf2dc",                    # snow
    "50": "\uf75f",                    # mist
}


def get(url):
    request = urllib.request.Request(url, headers={"User-Agent": "waybar-weather"})
    with urllib.request.urlopen(request, timeout=10) as response:
        return json.load(response)


def api_key():
    key = subprocess.run(["secret-tool", "lookup", "service", "waybar-openweathermap"],
                         stdout=subprocess.PIPE, text=True, timeout=10).stdout.strip()
    if not key:
        raise LookupError
    return key


def load():
    # Lock so that the two modules share one request
    with open(CACHE, "a+") as f:
        fcntl.flock(f, fcntl.LOCK_EX)
        f.seek(0)
        cached = f.read()
        if cached and time.time() - os.fstat(f.fileno()).st_mtime < MAX_AGE:
            return json.loads(cached)
        here = get("https://freegeoip.app/json/")
        weather = get("https://api.openweathermap.org/data/2.5/weather?" + urllib.parse.urlencode({
            "lat": here["latitude"], "lon": here["longitude"],
            "units": "imperial", "appid": api_key(),
        }))
        f.truncate(0)
        f.write(json.dumps(weather))
        return weather


def main(mode):
    try:
        w = load()
        now = w["weather"][0]
        wind = w["wind"]
        clock = lambda t: time.strftime("%-I:%M %p", time.localtime(t))
        icon = ICONS.get(now["icon"]) or ICONS.get(now["icon"][:2], "")
        details = [
            now["description"],
            f"\uf72e {wind['speed']:.0f}mph {DIRECTIONS[round(wind.get('deg', 0) / 22.5) % 16]}",
            f"\uf043 {w['main']['humidity']}%",
            f"\uf185 {clock(w['sys']['sunrise'])} \uf186 {clock(w['sys']['sunset'])}",
        ]
        if mode == "summary":
            out = {"text": f"{icon} {w['main']['temp']:.0f}°F",
                   "tooltip": "\n".join([w["name"], f"Feels like {w['main']['feels_like']:.0f}°F"])}
        else:
            out = {"text": "  ".join(details)}
    except LookupError as e:
        # Also covers a missing field in a response
        reason = "API key not set up, see weather.py" if type(e) is LookupError else "unexpected response"
        out = {"text": "\uf071" if mode == "summary" else "weather unavailable",
               "tooltip": f"Weather: {reason}", "class": "error"}
    except Exception as e:
        # Only the type: HTTP errors could include the URL, which has the key in it
        out = {"text": "\uf071" if mode == "summary" else "weather unavailable",
               "tooltip": f"Weather unavailable ({type(e).__name__})", "class": "error"}
    print(json.dumps(out))


main(sys.argv[1])
