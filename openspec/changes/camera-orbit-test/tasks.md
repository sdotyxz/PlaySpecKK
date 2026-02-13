## 1. Project Setup

- [x] 1.1 Create test scene with Camera3D node and placeholder target
- [x] 1.2 Set up Input Map actions for WASD keys (orbit_left, orbit_right)

## 2. Core Camera Orbit System

- [x] 2.1 Create CameraOrbit.gd script extending Node3D
- [x] 2.2 Implement target point property (Vector3) with setter
- [x] 2.3 Implement orbit radius property with default value
- [x] 2.4 Implement orbit speed property (degrees per second)

## 3. Input Handling

- [x] 3.1 Read orbit_left input in _process
- [x] 3.2 Read orbit_right input in _process
- [x] 3.3 Calculate rotation direction based on input

## 4. Camera Movement

- [x] 4.1 Calculate camera position on orbit circle based on current angle
- [x] 4.2 Update camera position smoothly using lerp
- [x] 4.3 Make camera look_at target point every frame
- [x] 4.4 Increment/decrement orbit angle based on input and speed

## 5. Testing & Verification

- [ ] 5.1 Test clockwise rotation (D key)
- [ ] 5.2 Test counter-clockwise rotation (A key)
- [ ] 5.3 Verify constant distance from target
- [ ] 5.4 Verify smooth motion without jitter
- [ ] 5.5 Test changing target position at runtime
