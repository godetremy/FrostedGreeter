public class Configuration {
	private const string	schema = "x.dm.frostedgreeter";
	private const string 	group = "greeter";
	private const string	configuration_path = "/etc/lightdm/frostedgreeter.conf";

	private Settings		settings;
	private KeyFile			keyfile;

	public const string		key_background = "background";

	public Configuration() {
		try {
			settings = new Settings (schema);
			keyfile = new KeyFile ();

			if (FileUtils.test (configuration_path, FileTest.EXISTS))
            	keyfile.load_from_file (configuration_path, KeyFileFlags.NONE);

	        var string_keys = new List<string> ();
	        string_keys.append (key_background);

	        foreach (string key in string_keys) {
	        	if (keyfile.has_group (group) && keyfile.has_key (group, key)) {
	             	settings.set_string (key, keyfile.get_string (group, key));
	         	} else {
	        		settings.reset(key);
	          	}
	        }
        } catch (Error err) {
			error("Failed to open configuration. Using default value. Reason : %s", err.message);
		}
	}

	public string get_string_key(string key) {
		return settings.get_string(key);
	}

	public string get_background() {
		return get_string_key(key_background);
	}
}
