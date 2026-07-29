import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class IniWfApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
    }

    function onStop(state as Dictionary?) as Void {
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [new IniWfView()];
    }
}

function getApp() as IniWfApp {
    return Application.getApp() as IniWfApp;
}
