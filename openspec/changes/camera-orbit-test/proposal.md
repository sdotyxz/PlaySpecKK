## Why

需要实现一个相机环绕测试系统，用于验证相机在场景中围绕目标点平滑旋转的功能。这将作为相机控制系统的基础功能，用于支持后续的相机预览和测试工作流。

## What Changes

- 实现相机环绕（Camera Orbit）功能，支持围绕目标点进行水平旋转
- 添加键盘控制输入系统，支持 WASD 控制相机旋转方向
- 实现平滑插值，确保相机运动流畅
- 添加目标点（Target）系统，允许相机环绕指定位置

## Capabilities

### New Capabilities
- `camera-orbit`: 相机环绕系统，支持围绕目标点进行旋转控制，包含键盘输入处理和相机位置更新

### Modified Capabilities
<!-- 无现有能力修改 -->

## Impact

- 新增 Camera3D 节点和相机控制脚本
- 新增 Input 处理系统
- 新增目标点（Target）管理组件
- 影响场景加载和初始化流程
