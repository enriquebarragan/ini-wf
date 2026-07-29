import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Position;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.Weather;
import Toybox.WatchUi;

class IniWfView extends WatchUi.WatchFace {
    var _lastHour = -1;
    var _lastMinute = -1;
    var _lastDateKey = -1;
    var _sunText = "sun=--:--/--:--";
    var _timeText = "";
    var _dateText = "";
    var _batteryText = "";
    var _stepsText = "";

    function initialize() {
        WatchFace.initialize();
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var clock = System.getClockTime();

        if (clock.hour != _lastHour || clock.min != _lastMinute) {
            _lastHour = clock.hour;
            _lastMinute = clock.min;

            var date = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
            var dateKey = (date.year * 10000) + (date.month * 100) + date.day;
            if (dateKey != _lastDateKey) {
                _lastDateKey = dateKey;
                _sunText = _getSunText();
            }

            _timeText = "time=" + _displayHour(clock.hour).toString() + ":" + clock.min.format("%02d");
            _dateText = "date=" + date.year.toString() + "-" + date.month.toString() + "-" + date.day.toString();
            _batteryText = "battery=" + System.getSystemStats().battery.toNumber().toString();
            var steps = ActivityMonitor.getInfo().steps;
            _stepsText = "steps=" + ((steps == null) ? "--" : steps.toString());
        }

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);

        var x = 54;
        var y = 48;
        var lineHeight = 22;
        dc.drawText(x, y, Graphics.FONT_XTINY, _timeText, Graphics.TEXT_JUSTIFY_LEFT);
        dc.drawText(x, y + lineHeight, Graphics.FONT_XTINY, _dateText, Graphics.TEXT_JUSTIFY_LEFT);
        dc.drawText(x, y + (lineHeight * 2), Graphics.FONT_XTINY, _sunText, Graphics.TEXT_JUSTIFY_LEFT);
        dc.drawText(x, y + (lineHeight * 3), Graphics.FONT_XTINY, _batteryText, Graphics.TEXT_JUSTIFY_LEFT);
        dc.drawText(x, y + (lineHeight * 4), Graphics.FONT_XTINY, _stepsText, Graphics.TEXT_JUSTIFY_LEFT);
    }

    function _getSunText() as Lang.String {
        try {
            var positionInfo = Position.getInfo();
            if (positionInfo == null || positionInfo.position == null) {
                return "sun=--:--/--:--";
            }

            var today = Time.today();
            var sunrise = Weather.getSunrise(positionInfo.position, today);
            var sunset = Weather.getSunset(positionInfo.position, today);
            if (sunrise == null || sunset == null) {
                return "sun=--:--/--:--";
            }

            var sunriseInfo = Gregorian.info(sunrise, Time.FORMAT_SHORT);
            var sunsetInfo = Gregorian.info(sunset, Time.FORMAT_SHORT);
            return "sun=" + _formatTime(sunriseInfo.hour, sunriseInfo.min) + "/" + _formatTime(sunsetInfo.hour, sunsetInfo.min);
        } catch (ex) {
            return "sun=--:--/--:--";
        }
    }

    function _formatTime(hour as Lang.Number, minute as Lang.Number) as Lang.String {
        return _displayHour(hour).toString() + ":" + minute.format("%02d");
    }

    function _displayHour(hour as Lang.Number) as Lang.Number {
        if (System.getDeviceSettings().is24Hour) {
            return hour;
        }
        if (hour == 0) {
            return 12;
        }
        return (hour > 12) ? hour - 12 : hour;
    }
}
