using Toybox.WatchUi as Ui;
using Toybox.PersistedContent as PC;

class MainMenu extends Ui.Menu2 {
    var app;

    function initialize() {
        Ui.Menu2.initialize({
            :title    => "Workouts",
        });

        // populate dynamically from workouts stored on device
        var it = PC.getWorkouts();
        var count = 0;
        for (var wk = it.next(); wk != null; wk = it.next()) {
            addItem(new Ui.MenuItem(wk.getName(), null, wk.toIntent(), { }));
            count++;
        }

        // DEV only!
        // for (var i = 1; i <= 6; i++) {
        //     addItem(new Ui.MenuItem("6x"+i+"' tempo, 3' rust", null, "workout_"+i, {}));
        // }

        if (count == 0) {
            addItem(new Ui.MenuItem("No workouts found", null, null, { :disabled => true }));
        }
    }
}