variable "subscriber_email_addresses" {
  description = "Email addresses to subscribe to budget notifications"
  type        = list(string)
  default     = [
    "oleksiy_delendyk@epam.com", 
    "Vasyl_Samoilov@epam.com",
    "Kostiantyn_Yakubov@epam.com", 
    "Yevhenii_Mykhailin@epam.com",
    "Kostiantyn_Severenchuk@epam.com", 
    "fe9d9d68.epam.com@emea.teams.ms"
  ]
}

variable "tags" {
  description = "Key and value pair that will be added as tag"
  type        = map(string)
  default     = {}
}
