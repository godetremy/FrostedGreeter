[GtkTemplate (ui = "/ui/MainWindow.ui")]
public class MainWindow : Gtk.ApplicationWindow {
    private Gdk.Rectangle       			monitor_geometry;
    private Configuration					config;

    private MainContainer					main_container;
    [GtkChild] unowned Gtk.Overlay			overlay;
    [GtkChild] unowned Gtk.Picture			background;

    public MainWindow (Gtk.Application app) {
		Object(application: app);

		try {
		    this.monitor_geometry = get_default_monitor_geometry();
		} catch (MonitorError err) {
            this.monitor_geometry.width = 800;
            this.monitor_geometry.height = 600;
            error("Display error : %s", err.message);
		}

		set_default_size (this.monitor_geometry.width, this.monitor_geometry.height);

		this.config = new Configuration();
		this.main_container = new MainContainer();

		this.set_cursor (new Gdk.Cursor.from_name ("default", null));

		background.set_filename (config.get_background());

		overlay.add_overlay (this.main_container);
	}

	private Gdk.Rectangle get_default_monitor_geometry() throws MonitorError {
        Gdk.Display? display = Gdk.Display.get_default ();

        if (display == null)
            throw new MonitorError.NO_DISPLAY ("Failed to initialize Gdk.Display.");

        var monitors = display.get_monitors ();
        var monitor = monitors.get_item (0) as Gdk.Monitor;

        if (monitor == null)
            throw new MonitorError.NO_MONITOR ("No monitor available.");

        return monitor.get_geometry ();
    }
}
