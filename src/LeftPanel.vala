[GtkTemplate (ui = "/ui/LeftPanel.ui")]
public class LeftPanel : Gtk.Box {
	private LightDM.Greeter				greeter;
	private LightDM.UserList			userList;
	unowned GLib.List<LightDM.User>		users;

	private GLib.List<UserItem>			user_items;

	[GtkChild] unowned Gtk.Box			main;

	string								current_auth_password;
	UserItem							current_auth_item;

    construct {
        initialize_greeter();
        initialize_user_list();

        for (int i = 0; i < this.users.length(); i++) {
        	UserItem user_item = new UserItem (
         		this.users.nth_data(i),
           		(i, u, p) => authentificate(i, u, p),
             	() => close_all_user_items()
             );

        	if (i == 0)
       			user_item.set_open(true);

          	user_items.append(user_item);
          	main.append(user_item);
        }
	}

	private void initialize_greeter() {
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

	private void initialize_user_list() {
		this.userList = LightDM.UserList.get_instance();
		unowned var list = this.userList.get_users();

		list.sort((a, b) => {
            return (int)(a.uid > b.uid ? 1 : a.uid < b.uid ? -1 : 0);
        });
        this.users = list;
	}

	public void on_lightdm_show_prompt(string text, LightDM.PromptType type) {
		try {
			if (type == LightDM.PromptType.SECRET)
				greeter.respond(this.current_auth_password);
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
        this.current_auth_item.set_disabled(false);
        message ("Invalid credentials.");
	}

	private void authentificate(UserItem item, string username, string password) {
		try {
			this.current_auth_item = item;
			this.current_auth_password = password;

			this.current_auth_item.set_disabled(true);
			greeter.authenticate(username);
		} catch (Error e) {
			error (e.message);
		}
	}

	private void close_all_user_items() {
		user_items.foreach((item) => item.set_open(false));
	}
}
