# bags/ — 검증용 rosbag

`straight_a.bag` (1.5 MB / 105초) — 2026-08-05 실차 직선 녹화 시 동시 기록.

```
/Vehicle/kona/interface/fix                 2103 msgs  NavSatFix          20 Hz
/Vehicle/kona/interface/heading             2103 msgs  QuaternionStamped  20 Hz
/Vehicle/kona/interface/fix_quality         2102 msgs  UInt8              20 Hz
/Vehicle/kona/interface/probe_vehicle_data  5251 msgs  ProbeVehicleData   50 Hz
```

**Phase 3 자기재생 검증의 필수 자산.** 이게 있어야 차량 없이 follower를 검증할 수 있다.

```bash
./scripts/replay_test.sh straight_a bags/straight_a.bag 180
```

`probe_vehicle_data` 가 빠지면 replay 시 속도가 0으로 고정되어
lookahead 가 `ld_min` 에 묶이고 속도 P제어를 검증할 수 없다.
