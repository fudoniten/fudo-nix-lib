lib: site: config:
with lib;
let
  db-config = optionalString (config.database != null)
    ''
      type = "${config.database.type}"
      pdo_dsn = "host=${config.database.hostname};port=${toString config.database.port};dbname=${config.database.name}"
      pdo_user = "${config.database.user}"
      pdo_password = "${fileContents config.database.password-file}"
    '';

in ''
  [webmail]
  title = "${config.title}"
  loading_description = "${config.title}"
  favicon_url = "https://${site}/favicon.ico"
  theme = "${config.theme}"
  allow_themes = On
  allow_user_background = Off
  language = "en"
  language_admin = "en"
  allow_languages_on_settings = On
  allow_additional_accounts = On
  allow_additional_identities = On
  messages_per_page = ${toString config.messages-per-page}
  attachment_size_limit = ${toString config.max-upload-size}

  [interface]
  show_attachment_thumbnail = On

  [branding]

  [contacts]
  enable = On
  allow_sync = On
  sync_interval = 20
  suggestions_limit = 10
  ${db-config}

  [security]
  csrf_protection = On
  custom_server_signature = "SnappyMail"
  openpgp = On
  allow_admin_panel = Off
  hide_x_mailer_header = Off
  content_security_policy = ""

  [admin_panel]
  enabled = Off

  [login]
  default_domain = "${config.domain}"
  allow_languages_on_login = On
  determine_user_language = On
  determine_user_domain = Off

  [plugins]
  enable = Off

  [defaults]
  view_editor_type = "${config.edit-mode}"
  view_layout = ${if (config.layout-mode == "bottom") then "2" else "1"}
  contacts_autosave = On
  mail_use_threads = ${if config.enable-threading then "On" else "Off"}
  allow_draft_autosave = On
  mail_reply_same_folder = Off
  show_images = On

  [logs]
  enable = ${if config.debug then "On" else "Off"}

  [debug]
  enable = ${if config.debug then "On" else "Off"}
  hide_passwords = On
  filename = "log-{date:Y-m-d}.txt"

  [cache]
  enable = On
  index = "v1"
  fast_cache_driver = "files"
  fast_cache_index = "v1"
  http = On
  http_expires = 3600
  server_uids = On

  [labs]
  use_local_proxy_for_external_images = On
  image_exif_auto_rotate = On
''
