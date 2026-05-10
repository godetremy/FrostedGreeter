public class FrostedGreeter : Gtk.Application {
	private Gtk.CssProvider		css;

	construct {
		application_id = "com.godetremy.frostedgreeter";
	}

	public override void activate () {
		this.css = new Gtk.CssProvider ();
        this.css.load_from_resource ("/assets/style.css");

        Gtk.StyleContext.add_provider_for_display (
            Gdk.Display.get_default (),
            this.css,
            Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION
        );

		var win = new MainWindow(this);
		win.present ();
	}

	public static int main (string[] args) {
		var app = new FrostedGreeter ();
		return app.run (args);
	}
}
