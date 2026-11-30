output "queue_url" {
  value = aws_sqs_queue.jobs.id
}

output "topic_arn" {
  value = aws_sns_topic.alerts.arn
}
