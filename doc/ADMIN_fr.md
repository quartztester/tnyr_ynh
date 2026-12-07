L'application n'a pas de connexion propre et s'installe à la racine d'un domaine dédié (l'application web amont appelle son API sur l'origine du site, les sous-chemins ne sont donc pas pris en charge).

Par défaut l'application est publique : toute personne atteignant le domaine peut créer et résoudre des liens. Pour restreindre la création aux utilisateurs YunoHost, réglez la permission principale de l'app sur `all_users` dans le portail YunoHost — les liens ne se résoudront alors qu'utilisateurs connectés.

Les liens raccourcis sont stockés dans le fichier SQLite `__DATA_DIR__/urls.db`. Le backend Flask tourne derrière NGINX via `systemd` (`systemctl status __APP__`), avec son virtualenv dans `__INSTALL_DIR__/venv`.

Le mode historique côté serveur de l'amont (`TNYR_SALT1_HEX`/`TNYR_SALT2_HEX`, `/shorten-server`) et le `TNYR_DELETION_TOKEN` optionnel ne sont pas exposés par ce paquet ; le mode par défaut de chiffrement côté client n'en a pas besoin.
