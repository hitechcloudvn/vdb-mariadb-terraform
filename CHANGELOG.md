# Changelog

All notable changes to this project are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.1.0] - 2026-12-29

### Added
- Module `modules/vdb-mariadb` wrapping `hitechcloud_service` with typed, validated variables
  (plan, region, version 11.4/11.8/10.11, HA, backup retention, storage, VPC, read replicas, DBA,
  support, IP allow list, database name, cycle, label) mapped to product and option ids.
- Examples `basic` and `ha-production` (OTE sandbox by default).
- `scripts/install-provider.sh` (GitHub release + SHA256 verification into a filesystem mirror).
- CI: fmt, validate, `terraform test` with a mocked provider, gitleaks, policy.
