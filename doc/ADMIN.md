The app has no login of its own and is installed on the root of a dedicated domain (the upstream web app calls its API on the site origin, so sub-paths are not supported).

By default the app is public: anyone who can reach the domain can create and resolve links. To restrict link creation to YunoHost users, set the app's main permission to `all_users` in the YunoHost portal — note that links then only resolve for logged-in users.

Shortened links are stored in the SQLite file `__DATA_DIR__/urls.db`. The Flask backend runs behind NGINX via `systemd` (`systemctl status __APP__`), with its virtualenv in `__INSTALL_DIR__/venv`.

Upstream's legacy server-side mode (`TNYR_SALT1_HEX`/`TNYR_SALT2_HEX`, `/shorten-server`) and the optional `TNYR_DELETION_TOKEN` are not exposed by this package; the default client-side encryption mode does not need them.
