data "jamfplatform_pro_automated_device_enrollment" "instance" {
  name = var.ade_instance_name
}

resource "jamfplatform_pro_computer_prestage_enrollment" "standard" {
  display_name                          = "${var.name_prefix}${var.prestage_display_name}"
  device_enrollment_program_instance_id = data.jamfplatform_pro_automated_device_enrollment.instance.id

  make_mdm_profile_mandatory                    = true
  allow_mdm_profile_removal                     = false
  automatically_advance_through_setup_assistant = var.auto_advance_setup
  require_authentication                        = false
  use_existing_site_membership                  = false
  use_existing_location_information             = false
  enable_device_based_activation_lock           = false
  prevent_activation_lock                       = true
  default_prestage                              = var.default_prestage

  support_email_address = var.support_email == "" ? null : var.support_email
  support_phone_number  = var.support_phone == "" ? null : var.support_phone

  # Business-standard Setup Assistant: skip the consumer panes, keep the
  # essentials (language, Wi-Fi, FileVault pane stays interactive).
  skip_setup_items = {
    apple_id                 = true
    biometric                = false
    app_analytics            = true
    icloud_diagnostics       = true
    all_your_files_in_icloud = true
    intelligence             = true
    location                 = false
    payment                  = true
    privacy                  = false
    registration             = true
    transfer_information     = true
    screen_time              = true
    siri                     = true
    terms_of_address         = true
    terms_and_conditions     = false
    wallpaper                = true
    get_started              = false
  }
}
