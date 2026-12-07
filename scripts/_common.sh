#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Same placeholder rendering as upstream docker/entrypoint.sh
render_public_url() {
    local dist_dir="$install_dir/backend/dist"
    [ -d "$dist_dir" ] || return 0

    local public_url="https://$domain"
    local sed_url=$(printf '%s' "$public_url" | sed 's/[\/&]/\\&/g')
    local sed_domain=$(printf '%s' "$domain" | sed 's/[\/&]/\\&/g')

    find "$dist_dir" -type f \( -name "*.html" -o -name "*.xml" -o -name "*.json" -o -name "*.webmanifest" \) -print0 \
        | xargs -0 -r sed -i \
            -e "s/__TNYR_PUBLIC_URL__/$sed_url/g" \
            -e "s/__TNYR_DOMAIN__/$sed_domain/g" \
            -e "s/%VITE_PUBLIC_URL%/$sed_url/g" \
            -e "s/%VITE_DOMAIN%/$sed_domain/g"
}

build_frontend() {
    ynh_nodejs_install

    pushd "$install_dir/frontend"
    npm ci --no-audit --no-fund
    npm run build
    popd
}

setup_venv() {
    if [ ! -x "$install_dir/venv/bin/gunicorn" ]; then
        python3 -m venv "$install_dir/venv"
    fi
    "$install_dir/venv/bin/pip" install --requirement="$install_dir/backend/requirements.txt"
    chown -R "$app:www-data" "$install_dir"
}
