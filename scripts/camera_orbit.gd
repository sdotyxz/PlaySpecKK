extends Node3D

# ============================================
# 相机环绕控制器
# 实现围绕目标点的水平环绕功能
# ============================================

# 导出变量 - 可在编辑器中调整
@export var 目标点: Vector3 = Vector3.ZERO          # 环绕的中心点
@export var 环绕半径: float = 10.0                   # 相机与目标的距离
@export var 旋转速度: float = 30.0                   # 旋转速度（度/秒）
@export var 平滑系数: float = 5.0                    # 位置插值平滑系数
@export var 自动旋转: bool = true                    # 是否自动持续旋转
@export var 自动旋转速度: float = 10.0               # 自动旋转速度（度/秒）

# 内部变量
var 当前角度: float = 0.0                            # 当前环绕角度（度）
var 目标角度: float = 0.0                            # 目标角度
var 相机节点: Camera3D                              # 相机节点引用


func _ready():
	# 初始化相机节点
	_初始化相机()
	# 设置初始角度为45度（实现45度俯视角度）
	当前角度 = 45.0
	目标角度 = 45.0


func _初始化相机():
	# 查找或创建相机节点
	相机节点 = $Camera3D
	if 相机节点 == null:
		push_error("未找到 Camera3D 子节点！请确保场景中有 Camera3D 作为子节点。")
		return
	
	# 设置正交投影
	相机节点.projection = Camera3D.PROJECTION_ORTHOGONAL
	# 设置正交投影的视口尺寸
	相机节点.size = 20.0
	# 设置近裁剪面和远裁剪面
	相机节点.near = 0.1
	相机节点.far = 1000.0
	
	print("相机初始化完成：正交投影，45度俯视角度")


func _process(delta: float):
	# 处理输入
	_处理输入(delta)
	
	# 自动旋转模式
	if 自动旋转:
		目标角度 += 自动旋转速度 * delta
	
	# 使用线性插值实现平滑旋转
	当前角度 = lerp(当前角度, 目标角度, 平滑系数 * delta)
	
	# 更新相机位置
	_更新相机位置()
	
	# 让相机始终看向目标点
	相机节点.look_at(目标点, Vector3.UP)


func _处理输入(delta: float):
	# 检测键盘输入
	var 旋转方向: float = 0.0
	
	# A键 - 逆时针旋转（向左）
	if Input.is_action_pressed("orbit_left"):
		旋转方向 -= 1.0
	
	# D键 - 顺时针旋转（向右）
	if Input.is_action_pressed("orbit_right"):
		旋转方向 += 1.0
	
	# 根据输入调整目标角度
	if 旋转方向 != 0.0:
		目标角度 += 旋转方向 * 旋转速度 * delta
		# 可选：在手动控制时停止自动旋转
		# 自动旋转 = false


func _更新相机位置():
	# 将角度转换为弧度
	var 弧度: float = deg_to_rad(当前角度)
	
	# 计算相机在水平面上的位置（X-Z平面）
	# x = cos(角度) * 半径
	# z = sin(角度) * 半径
	var 偏移X: float = cos(弧度) * 环绕半径
	var 偏移Z: float = sin(弧度) * 环绕半径
	
	# 计算目标位置（45度俯视，所以Y轴也有偏移）
	var 目标位置 = 目标点 + Vector3(偏移X, 环绕半径, 偏移Z)
	
	# 平滑更新相机位置
	相机节点.position = 相机节点.position.lerp(目标位置, 0.1)


# ============================================
# 公共函数 - 供外部调用
# ============================================

# 设置新的目标点
func 设置目标点(新位置: Vector3):
	目标点 = 新位置


# 设置环绕半径
func 设置环绕半径(新半径: float):
	环绕半径 = 新半径


# 设置旋转速度
func 设置旋转速度(新速度: float):
	旋转速度 = 新速度


# 重置相机位置
func 重置相机():
	当前角度 = 45.0
	目标角度 = 45.0
	_更新相机位置()
