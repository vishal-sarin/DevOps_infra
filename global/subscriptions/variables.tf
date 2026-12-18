variable "subscription_associations" {
  description = "Map of environment label to subscription_id and target management_group_id."
  type = map(object({
    management_group_id = string
    subscription_id     = string
  }))
  default = {}
}
