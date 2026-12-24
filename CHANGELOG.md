# Changelog

## 1.2.1 (2026-12-24)

Needs Jamf Deployer 1.3.0 or later.

- **Check-in & Inventory** 1.0.1 lists the policy permissions (Read and Update) that Jamf needs for the check-in settings from Jamf Deployer 1.5.0 on.
- **Check-in & Inventory**’s README says that, over the Jamf Platform API, the block removes application search paths someone added in Jamf Pro; the built-in ones, such as /Applications/, stay.
- **Categories** 1.0.1 lists the Self Service read permission that Jamf needs to list categories through the Jamf Platform API.
- **Mac Preferences and Privacy** lists only the Jamf Connect permissions Jamf Account offers (Read and Update).
- **Mobile Passcode** 1.0.1 deploys when the name prefix contains `&`, `<` or `>` (such as “R&D - ”), and refuses a minimum length or inactivity time that isn’t a whole number. Profiles with other names are unchanged.
- The validation harness uses jamfplatform 1.13.0 and jamfprotect 0.13.0.

## 1.2.0 (2026-11-28)

Needs Jamf Deployer 1.3.0 or later. Earlier versions of the app can stay on 1.1.1.

- **Mac Maintenance**, **Mac Provisioning**, **FileVault Key Management**, **Rosetta 2** and **Self Service Maintenance** 1.0.1 use the current names for policy settings, and leave out Fix Disk Permissions, which Jamf Pro no longer offers. The policies do exactly what they did before.
- **Enrollment** and **Mobile Enrollment** 1.0.1, **Mac PreStages** and **iPad and iPhone PreStages** 1.0.2 use the current names for PreStage settings, which match the labels in Jamf Pro. Every PreStage keeps its settings; on iPads and iPhones, “MDM profile removable: off” is now written as “Prevent Unenrollment: on”. The Mac PreStages, which hold no configuration profiles, no longer turn on installing configuration profiles during setup.
- **Software Updates** 1.0.1 lists the Blueprints deploy permission it needs.
- Previews of these blocks no longer show deprecation warnings.
- The validation harness uses jamfplatform 1.10.0 and jamfprotect 0.13.0.

## 1.1.1 (2026-10-24)

- **Mac PreStages** and **iPad and iPhone PreStages** 1.0.1 no longer include device assignments, so they deploy without errors. Each tenant assigns its own devices.
- The shared iPad and iPhone PreStage is now named so the fleet groups recognise it.

## 1.1.0 (2026-10-24)

Thirteen new **fleet blocks** for a fleet split into one-to-one and shared devices, for Macs, iPads and iPhones, plus a **Fleet** preset:

- Fleet Foundation: groups, extension attributes and categories the other fleet blocks build on
- Mac Provisioning, Mac PreStages, Mac Security, FileVault Key Management, Mac Preferences and Privacy, macOS Update Profiles
- Microsoft Apps and Common Apps from the App Catalog
- Mac Maintenance and Saved Searches
- iPad and iPhone Restrictions and iPad and iPhone PreStages

The fleet blocks deploy through the Jamf Platform API. Some replace an existing block rather than add to it; each block’s README says which.

Also in this release: Check-in & Inventory lists the policy privileges its Jamf Pro API version needs, and the block list in the README is complete. The validation harness uses jamfplatform 1.6.0.

## 1.0.0 (2026-10-19)

The first release of the Jamf Deployer demo catalog: 17 building blocks for Jamf tenants (device groups, categories, extension attributes, enrollment, FileVault, software updates, CIS Level 1, Rosetta 2, tenant settings, Self Service, macOS version groups and mobile blocks) plus presets.

Every block deploys through the Jamf Platform API; all except Software Updates and Compliance — CIS Level 1 also deploy through the Jamf Pro API. Add this repository as a Git catalog source in Jamf Deployer 1.0.
