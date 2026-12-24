# Check-in & Inventory

Sets the tenant-wide computer check-in and inventory collection settings.

- **Check-in every** — how often Macs contact Jamf Pro (default 15 minutes).
- **Run policies at startup / login** — installs the startup script and login hook so policies with those triggers run.
- **Inventory** — reports application usage, software updates, local accounts, package receipts, printers, services and certificates. Home folder sizes are off by default because they slow inventory down.

Over the Jamf Platform API, the block removes application search paths that someone added in Jamf Pro; the built-in ones, such as /Applications/, stay.

These are tenant-wide settings: one block can own them. Removing the block keeps the current values in Jamf.

The block needs Read and Update on policies as well: Jamf keeps the network state change trigger setting in its policy properties.
