[GtkTemplate (ui = "/ui/LeftPanel.ui")]
public class LeftPanel : Gtk.Box {
	private LightDM.Greeter			greeter;
	[GtkChild] unowned Gtk.Entry	username;
	[GtkChild] unowned Gtk.Entry	password;

    construct {
    	this.greeter = new LightDM.Greeter ();
        try {
            if (!greeter.connect_to_daemon_sync ())
                error ("Failed to connect to LightDM\n");
        } catch (Error e) {
            error("Error: %s\n", e.message);
        }

        greeter.show_prompt.connect(on_lightdm_show_prompt);
        greeter.authentication_complete.connect(on_lightdm_authentication_complete);
	}

	public void on_lightdm_show_prompt(string text, LightDM.PromptType type) {
		try {
			if (type == LightDM.PromptType.SECRET)
				greeter.respond(password.text);
		} catch (Error e) {
			error("Error: %s\n", e.message);
		}
	}

	public void on_lightdm_authentication_complete() {
		try {
			if (greeter.is_authenticated) {
   				greeter.start_session_sync (null);
            	return;
            }
		} catch (Error e) {
			error("Error: %s\n", e.message);
		}
        set_inputs_sensitive(false);
        message ("Invalid credentials.");
	}

	[GtkCallback]
	public void on_password_activate() {
		try {
			set_inputs_sensitive(true);
			greeter.authenticate(username.text);
		} catch (Error e) {
			error (e.message);
		}
	}

	private void set_inputs_sensitive(bool sensitive) {
        this.username.set_sensitive  (!sensitive);
        this.password.set_sensitive (!sensitive);
    }
}
