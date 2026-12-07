Tnyr.me must be installed on the root of a domain (no sub-path): the upstream web app calls its API on the site origin, so `https://domain.tld/tnyr` would break. Use a dedicated (sub)domain.

By default the app is public: anyone reaching the domain can create links. You can restrict it later via the app's permission in the portal.
