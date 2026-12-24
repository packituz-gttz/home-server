resource "grafana_apps_notifications_receiver_v1beta1" "telegram" {
  metadata {
    uid = "notification-admins"
  }

  spec {
    title = "Notification Admins"

    telegram_v1 {
      chat_id = var.telegram_bot_chat_id
      token   = var.telegram_bot_token
      uid = "telegram-bot"
  }
  }
}

resource "grafana_contact_point" "telegram" {
  name = "Telegram Bot"

  telegram {
    chat_id = var.telegram_bot_chat_id
    token   = var.telegram_bot_token
  }
}