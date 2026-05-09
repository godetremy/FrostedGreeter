gnome = import('gnome')

# Desktop file
install_data(
    'FrostedGreeter.desktop',
    install_dir: get_option('datadir') / 'xgreeters',
)

# Shema
install_data(
	'x.dm.frostedgreeter.gschema.xml',
	install_dir: join_paths(get_option('datadir'), 'glib-2.0', 'schemas')
)

gnome.post_install(
	glib_compile_schemas: true
)

# Ressources
resources = gnome.compile_resources(
    'resources', 'gresource.xml',
    source_dir: 'assets',
)
