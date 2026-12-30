using Toybox.Graphics;
using Toybox.System;
using Toybox.Time;
using Toybox.Time.Gregorian;
using Toybox.WatchUi;

class PetiPhoenixView extends WatchUi.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var clock = System.getClockTime();

        var hh = clock.hour;
        var mm = clock.min;
        var hourText = (hh < 10) ? ("0" + hh) : hh.toString();
        var minText = (mm < 10) ? ("0" + mm) : mm.toString();

        dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_BLACK);
        dc.drawRectangle(8, 8, w - 16, h - 16);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.drawText(cx, h * 0.18, Graphics.FONT_MEDIUM, "PETI APA",
                    Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.drawText(cx, h * 0.39, Graphics.FONT_LARGE,
                    hourText + ":" + minText, Graphics.TEXT_JUSTIFY_CENTER);

        var info = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);
        dc.setColor(Graphics.COLOR_LT_BLUE, Graphics.COLOR_BLACK);
        dc.drawText(cx, h * 0.56, Graphics.FONT_SMALL,
                    info.day.toString() + "." + info.month.toString() + "." + info.year.toString(),
                    Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.drawText(cx, h * 0.70, Graphics.FONT_SMALL,
                    "PHOENIX  |  RUN", Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(cx, h * 0.80, Graphics.FONT_XTINY,
                    "BLUE EDITION", Graphics.TEXT_JUSTIFY_CENTER);
    }
}
