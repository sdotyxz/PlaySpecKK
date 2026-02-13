## ADDED Requirements

### Requirement: Camera orbits target point horizontally
The system SHALL allow the camera to rotate around a target point on the horizontal plane (Y-axis rotation).

#### Scenario: Camera rotates clockwise
- **WHEN** the 'D' key is pressed
- **THEN** the camera SHALL move clockwise around the target point

#### Scenario: Camera rotates counter-clockwise
- **WHEN** the 'A' key is pressed
- **THEN** the camera SHALL move counter-clockwise around the target point

### Requirement: Camera maintains constant distance from target
The system SHALL maintain a fixed distance between the camera and the target point during rotation.

#### Scenario: Distance remains constant during rotation
- **WHEN** the camera is rotating around the target
- **THEN** the distance from camera to target SHALL remain within 0.1 units of the configured orbit radius

### Requirement: Camera movement is smooth
The system SHALL apply interpolation to camera position updates to ensure smooth motion.

#### Scenario: Smooth transition when changing direction
- **WHEN** the rotation direction changes from clockwise to counter-clockwise
- **THEN** the camera SHALL transition smoothly without abrupt jumps

### Requirement: Target point is configurable
The system SHALL allow setting and updating the target point that the camera orbits around.

#### Scenario: Set target position via code
- **WHEN** the target position is set to a new Vector3 value
- **THEN** the camera SHALL adjust its orbit to center on the new target position

### Requirement: Orbit speed is configurable
The system SHALL allow configuring the speed of camera rotation.

#### Scenario: Adjust rotation speed
- **WHEN** the orbit speed is set to a new value
- **THEN** the camera SHALL rotate at the new speed proportionally
