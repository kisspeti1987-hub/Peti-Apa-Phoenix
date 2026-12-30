using Toybox.Application;
using Toybox.WatchUi;

class PetiPhoenixApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [ new PetiPhoenixView() ];
    }
}
