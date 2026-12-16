subdir('moves')
subdir('particles')

battle_sprites = []
base_directory = meson.current_source_dir()
base_build_directory = meson.current_build_dir()

subdir('ball_throws')
subdir('healthbox')
subdir('interface')
subdir('misc')
subdir('terrain')
subdir('trainer_backs')
subdir('type_icons')

# The reference retains the full file and FAT while shortening only the GMIF size.
archive_pack_command = [nitroarc_exe]
if get_option('revision') == '0' and get_option('renegade_archive_headers')
    archive_pack_command = [
        find_program('python3'),
        files('../../../tools/renegade/pack_archive.py'),
        '16', '@OUTPUT0@', nitroarc_exe,
    ]
endif

battle_sprites_narc = custom_target(
  'sprites.narc',
  output: [ 'sprites.narc', 'sprites.naix', 'sprites.recs' ],
  input: battle_sprites,

  command: archive_pack_command + [
    '--create',
    '--index',
    '--files-from', files('sprites.order'),
    '--file', '@OUTPUT0@',
    '@PRIVATE_DIR@',
  ],
)

nitrofs_files += battle_sprites_narc
naix_headers += battle_sprites_narc[1]
