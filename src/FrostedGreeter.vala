public class FrostedGreeter : Gtk.Application {
	construct {
		application_id = "com.godetremy.frostedgreeter";
	}

	public override void activate () {
		var win = new MainWindow(this);

		win.present ();
	}

	public static int main (string[] args) {
		var app = new FrostedGreeter ();
		return app.run (args);
	}
}
