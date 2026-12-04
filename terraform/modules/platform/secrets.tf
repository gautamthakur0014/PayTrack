resource "aws_secretsmanager_secret" "server" {
  name                    = "paytrack/${var.env}/server"
  description             = "PayTrack API environment variables (${var.env})"
  recovery_window_in_days = 0
}
