# Enrollment

A computer PreStage for Automated Device Enrollment: devices become
supervised, MDM cannot be removed, Activation Lock is prevented, and the
consumer Setup Assistant panes (Apple ID, Siri, Screen Time, payments…) are
skipped.

Needs an Automated Device Enrollment instance in Jamf Pro (the token from
Apple Business or Apple School Manager). Upload it in the tenant's Day 0 Setup
first, and set the block's "Automated Device Enrollment instance" to that
instance's name.
