# Co-Management Workload Cutover Plan

1. Enable Cloud Attach + Auto-Enroll Pilot Collection (50 IT devices).
2. Shift sliders in strict order: Compliance -> Endpoint Protection -> Windows Update -> Device Config -> Client Apps.
3. Export legacy GPOs via `Backup-GPO`, import XML into Intune Group Policy Analytics, and convert to Settings Catalog.
