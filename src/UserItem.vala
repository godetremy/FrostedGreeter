public delegate void RequestAuthentificationMethod(UserItem item, string username, string password);
public delegate void CloseAllUserItemsMethod();

[GtkTemplate (ui = "/ui/UserItem.ui")]
public class UserItem : Gtk.Box {
	private LightDM.User				user;
	RequestAuthentificationMethod		request_authentification;
	CloseAllUserItemsMethod				close_all_user_items;

	[GtkChild] unowned Gtk.Label		username;
	[GtkChild] unowned Gtk.Image		image;
	[GtkChild] unowned Gtk.Revealer		details;
	[GtkChild] unowned Gtk.Entry		password;

	public UserItem (LightDM.User user, RequestAuthentificationMethod request_authentification, CloseAllUserItemsMethod close_all_user_items) {
		this.user = user;
		this.request_authentification = request_authentification;
		this.close_all_user_items = close_all_user_items;
		initialize_ui();
	}

	private void initialize_ui() {
		image.file = user.image;
		username.label = user.display_name;
	}

	public void set_disabled(bool disabled) {
		password.set_sensitive(!disabled);
	}

	public void set_open(bool open) {
		details.set_reveal_child(open);
	}

	[GtkCallback]
	public void on_password_activate() {
		request_authentification(this, user.real_name, password.text);
	}

	[GtkCallback]
	public void on_select_user() {
		close_all_user_items();
		this.set_open(true);
	}
}
