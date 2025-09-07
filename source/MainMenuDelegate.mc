import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class MainMenuDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as WatchUi.MenuItem) {
        var id = item.getId();
        if (id instanceof System.Intent) {
            System.println("We found a intend, lets open it up!");
            System.exitTo(id);
        }

        System.println("Selected:");
        System.println(item.getId());
        System.println(item.getLabel());
    }

    function onBack() {
        System.println("Exit App");
        System.exit();
    }
}