# Changelog

## [2.0.0](https://github.com/Taelron/platform-infra/compare/foundation-v1.0.0...foundation-v2.0.0) (2026-12-06)


### ⚠ BREAKING CHANGES

* **foundation:** r8i.4xlarge host, smaller k3s, PostgreSQL and Garage volumes, shared volume (Part of TAE-139) ([#71](https://github.com/Taelron/platform-infra/issues/71))

### Features

* **foundation:** cost anomaly alerts, budget at $250 before tax (Part of TAE-157) ([#72](https://github.com/Taelron/platform-infra/issues/72)) ([2d193f4](https://github.com/Taelron/platform-infra/commit/2d193f411c4aa7b7810c3b29ccb301c32b2830c4))
* **foundation:** host reads only /taelron/core in SSM (Part of TAE-138) ([#61](https://github.com/Taelron/platform-infra/issues/61)) ([20c7aa3](https://github.com/Taelron/platform-infra/commit/20c7aa3ae23576c590004573388cf2c1eb7fdcaa))
* **foundation:** r8i.4xlarge host, smaller k3s, PostgreSQL and Garage volumes, shared volume (Part of TAE-139) ([#71](https://github.com/Taelron/platform-infra/issues/71)) ([e80660e](https://github.com/Taelron/platform-infra/commit/e80660e359350bb69657a350d6820d1e6c9af546))
* **foundation:** test and demo volumes (Part of TAE-139) ([#121](https://github.com/Taelron/platform-infra/issues/121)) ([30cfed6](https://github.com/Taelron/platform-infra/commit/30cfed6e713e784d96c9f7f2771a342a2bed4c2a))
* **foundation:** test and demo volumes at 40 GB (Part of TAE-139) ([#122](https://github.com/Taelron/platform-infra/issues/122)) ([e96dfdf](https://github.com/Taelron/platform-infra/commit/e96dfdff5ce975d294394ea30c097ba1d075e232))


### Bug Fixes

* **foundation:** delete the M3 k3s, PostgreSQL and Garage volumes, prevent_destroy dropped on purpose (Part of TAE-139) ([#76](https://github.com/Taelron/platform-infra/issues/76)) ([04f26d2](https://github.com/Taelron/platform-infra/commit/04f26d2ff201c24ceba9053371b6bec1e5fb4873))
* **foundation:** SSH from the RHEL box's new outbound address (Part of TAE-139) ([#75](https://github.com/Taelron/platform-infra/issues/75)) ([2de58dd](https://github.com/Taelron/platform-infra/commit/2de58dd3f840dcbe3ef98ebaf408e70c79c1eb60))

## 1.0.0 (2026-11-14)


### ⚠ BREAKING CHANGES

* **foundation:** remove the cluster volumes until their clusters exist (Part of TAE-137) ([#30](https://github.com/Taelron/platform-infra/issues/30))

### Features

* **ci:** plan on pull request, apply on merge after approval ([2b539bd](https://github.com/Taelron/platform-infra/commit/2b539bd0512c464694b01201a0ff7c7b4d40d424))
* **foundation:** remove the cluster volumes until their clusters exist (Part of TAE-137) ([#30](https://github.com/Taelron/platform-infra/issues/30)) ([30ea3c7](https://github.com/Taelron/platform-infra/commit/30ea3c73b3b3f9a33728344c893742beb7677069))
* **tofu:** budget and backup buckets ([7695539](https://github.com/Taelron/platform-infra/commit/7695539d910f8c322ef3f3417282a8808cd3c022))
* **tofu:** four wildcard certificates for the load balancer ([3b4e142](https://github.com/Taelron/platform-infra/commit/3b4e142a88926b6611659018750e0d7937e2ee7c))
* **tofu:** GitHub settings in code, apply environment renamed aws-apply ([0c46f89](https://github.com/Taelron/platform-infra/commit/0c46f89679cdedd0de49ec04496f0b3d92deb0b7))
* **tofu:** host platform-aws-01, volumes, snapshots, nightly stop ([3e77b9d](https://github.com/Taelron/platform-infra/commit/3e77b9d1a5766b145e12891d961302390d068983))
* **tofu:** load balancer, Component tags on the platform ([5a0a9b1](https://github.com/Taelron/platform-infra/commit/5a0a9b16fd0a4ee3c96166d09941c05f51e90364))
* **tofu:** platform network ([3e28ddc](https://github.com/Taelron/platform-infra/commit/3e28ddce622b6e8f3769060d9480277db51c0f96))
