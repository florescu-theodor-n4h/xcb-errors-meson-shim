project('xcb-util-errors', 'c', version: '1.0.1')

   src   = meson.current_source_dir()
   bld   = meson.current_build_dir() / 'autotools'
   stage = meson.current_build_dir() / 'stage'

   autotools = custom_target('xcb-errors-autotools',
     output: ['libxcb-errors.so.0.0.1', 'xcb_errors.h'],
     command: [find_program('sh'), files('build.sh'), src, bld, stage, '@OUTPUT0@', '@OUTPUT1@'],
     build_by_default: true,
     install: true,
     install_dir: [get_option('libdir'), get_option('includedir') / 'xcb'],
   )

   install_symlink('libxcb-errors.so.0', pointing_to: 'libxcb-errors.so.0.0.1',
     install_dir: get_option('libdir'))
   install_symlink('libxcb-errors.so', pointing_to: 'libxcb-errors.so.0',
     install_dir: get_option('libdir'))

   # Build-time use: mesa compiles against the staged copy
   xcb_errors_dep = declare_dependency(
     compile_args: ['-I' + stage / 'usr' / 'include'],
     link_args: ['-L' + stage / 'usr' / 'lib', '-lxcb-errors',
                 '-Wl,-rpath,' + stage / 'usr' / 'lib'],
     sources: autotools[1],
   )

   meson.override_dependency('xcb-errors', xcb_errors_dep)

