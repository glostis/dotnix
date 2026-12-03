build:
	for dispo in *.toml; do kalamine build $$dispo; done
	sed -i '/SPCE/a\    key <RCTL> { [ Multi_key ] };' dist/*.xkb_keymap
