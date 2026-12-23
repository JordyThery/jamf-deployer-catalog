variable "name_prefix" {
  description = "Prefix applied to every object name."
  type        = string
}

variable "managed_by_tag" {
  description = "Provenance tag written into descriptions and notes."
  type        = string
}

variable "scope_jamf_pro_mobile_group_id" {
  description = "Numeric Jamf Pro ID of the mobile device group this block targets."
  type        = string
}

variable "category_id" {
  description = "Jamf Pro category for the profile."
  type        = string
  default     = "-1"
}

variable "minimum_length" {
  description = "Minimum passcode length."
  type        = number
  default     = 6

  validation {
    condition     = floor(var.minimum_length) == var.minimum_length && var.minimum_length >= 1 && var.minimum_length <= 16
    error_message = "The minimum passcode length is a whole number from 1 to 16."
  }
}

variable "max_inactivity_minutes" {
  description = "Minutes of inactivity before the device locks."
  type        = number
  default     = 5

  validation {
    condition     = floor(var.max_inactivity_minutes) == var.max_inactivity_minutes && var.max_inactivity_minutes >= 1
    error_message = "The minutes of inactivity are a whole number of at least 1."
  }
}
