gnome = import('gnome')

srcs_blueprint = files(
	'LeftPanel.blp',
	'MainContainer.blp',
	'MainWindow.blp',
	'UserItem.blp',
)

blueprints = custom_target(
	'blueprints',
	input: srcs_blueprint,
	output: '.',
	command: [
		find_program('blueprint-compiler'),
		'batch-compile',
		'@OUTPUT@',
		'@CURRENT_SOURCE_DIR@',
		'@INPUT@',
	],
)

asresources = gnome.compile_resources(
	'as-resources',
	'gresource.xml',
	dependencies: [blueprints],
	source_dir: 'ui',
	c_name: 'as',
)
