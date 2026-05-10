project('FrostedGreeter', ['c', 'vala'],
  version : '0.1',
  default_options : ['warning_level=3'])

dependencies = [
    dependency('gtk4'),
    dependency('liblightdm-gobject-1')
]

subdir('assets')
subdir('ui')
subdir('src')

executable(
    'FrostedGreeter',
    sources,
    asresources,
    resources,
    dependencies: dependencies,
    install : true
)
