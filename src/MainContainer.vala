[GtkTemplate (ui = "/ui/MainContainer.ui")]
public class MainContainer : Gtk.Box {
    public MainContainer () {
    	typeof (LeftPanel).ensure ();
   		Object();
	}
}
