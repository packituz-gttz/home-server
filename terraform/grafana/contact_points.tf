resource "grafana_apps_notifications_receiver_v1beta1" "telegram" {
  name = "Telegram Bot"

  telegram {
    chat_id = var.telegram_bot_chat_id
    token   = var.telegram_bot_token
  }
}