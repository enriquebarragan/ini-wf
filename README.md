# INI Watchface

A Garmin watch face for the Forerunner 55.

It is meant to look like a key-value `config.ini` file.

The watch face redraws once per minute, or once per second while active. Sunrise and sunset use the device's last-known position instead of starting a GPS lookup. I tested partial redraws, but the battery savings were not worth the extra complexity, and I was not confident they would avoid weird edge cases over time.

You can sideload the watch face using `iniwf.prg`, or build it yourself by following Garmin's [development environment setup guide](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/#getting-started).


## Sideload to a Forerunner 55

1. Connect the watch to your Windows PC with its USB charging cable. It should
   appear in File Explorer as a Garmin drive.
2. Download the iniwf.prg file.
3. In File Explorer, copy the `.prg` file to `GARMIN/APPS` on the watch.
4. Eject the watch, then choose the watch face from the watch's watch face selection screen.

Garmin's official [side-loading instructions](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/)
describe the same Build for Device workflow and `GARMIN/APPS` destination.
