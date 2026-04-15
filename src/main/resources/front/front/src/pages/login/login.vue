<template>
	<div>
		<div class="login-container">
			<el-form ref="loginForm" :model="loginForm" :rules="rules" class="login_form animate__animated animate__slideInRight">
				<div class="login_form2">
					<div class="title-container">
						<h1 class="login-title">宠物领养管理系统</h1>
						<p class="subtitle">用爱心呵护每一个生命</p>
					</div>
					<div v-if="loginType==1" class="list-item" prop="username">
						<div class="lable">
							<i class="el-icon-user"></i>
							账号
						</div>
						<input v-model="loginForm.username" placeholder="请输入账号">
					</div>
					<div v-if="loginType==1" class="list-item" prop="password">
						<div class="lable">
							<i class="el-icon-lock"></i>
							密码
						</div>
						<div class="password-box">
							<input v-model="loginForm.password" placeholder="请输入密码" :type="showPassword?'text':'password'">
							<span class="icon iconfont" :class="showPassword?'el-icon-view':'el-icon-hide'" @click="showPassword=!showPassword"></span>
						</div>
					</div>

					<div class="list-item select" v-if="roles.length>1">
						<div class="lable">
							<i class="el-icon-user-solid"></i>
							角色
						</div>
						<el-select v-model="loginForm.tableName" placeholder="请选择角色" @change="selectChange">
							<el-option v-for="item,index in roles" :key="index" :label="item.roleName" :value="item.tableName" />
						</el-select>
					</div>

			
					<div class="list-btn">
						<el-button class="login_btn" v-if="loginType==1" @click="submitForm('loginForm')">登录</el-button>

						<div class="list-btn2">
							<router-link class="register_btn" :to="{path: '/register', query: {role: item.tableName,pageFlag:'register'}}" v-if="item.hasFrontRegister=='是'" v-for="(item, index) in roles" :key="index">注册{{item.roleName.replace('注册','')}}</router-link>
							<router-link class="resetpwd_btn" :to="{path: '/register', query: {pageFlag:'security1'}}">忘记密码？</router-link>
						</div>
					</div>
				</div>
				<div class="idea1"></div>
				<div class="idea2"></div>
			</el-form>
		</div>
	</div>
</template>

<script>
	import 'animate.css';
import menu from '@/config/menu'
export default {
	//数据集合
	data() {
		return {
            baseUrl: this.$config.baseUrl,
            loginType: 1,
			roleMenus: [],
			loginForm: {
				username: '',
				password: '',
				tableName: '',
			},
			role: '',
            roles: [],
			rules: {
				username: [
					{ required: true, message: '请输入账号', trigger: 'blur' }
				],
				password: [
					{ required: true, message: '请输入密码', trigger: 'blur' }
				]
			},
			codes: [{
				num: 1,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 2,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 3,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 4,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}],
			flag: false,
			verifyCheck2: false,
			showPassword: false,
		}
	},
	components: {
	},
	created() {
		this.roleMenus = menu.list()
		for(let item in this.roleMenus) {
			if(this.roleMenus[item].hasFrontLogin=='是') {
				this.roles.push(this.roleMenus[item]);
			}
		}
		
	},
	mounted() {
	},
	//方法集合
	methods: {
		randomString() {
			var len = 4;
			var chars = [
				'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k',
				'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v',
				'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G',
				'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R',
				'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '0', '1', '2',
				'3', '4', '5', '6', '7', '8', '9'
			]
			var colors = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f']
			var sizes = ['14', '15', '16', '17', '18']
			
			var output = []
			for (var i = 0; i < len; i++) {
				// 随机验证码
				var key = Math.floor(Math.random() * chars.length)
				this.codes[i].num = chars[key]
				// 随机验证码颜色
				var code = '#'
				for (var j = 0; j < 6; j++) {
					var key = Math.floor(Math.random() * colors.length)
					code += colors[key]
				}
				this.codes[i].color = code
				// 随机验证码方向
				var rotate = Math.floor(Math.random() * 45)
				var plus = Math.floor(Math.random() * 2)
				if (plus == 1) rotate = '-' + rotate
				this.codes[i].rotate = 'rotate(' + rotate + 'deg)'
				// 随机验证码字体大小
				var size = Math.floor(Math.random() * sizes.length)
				this.codes[i].size = sizes[size] + 'px'
			}
		},
		selectChange(e){
			for(let x in this.roles){
				if(this.roles[x].tableName == e){
					this.role = this.roles[x].roleName
				}
			}
		},
		submitForm(formName) {
			if (this.roles.length!=1) {
				if (!this.role) {
					this.$message.error("请选择登录用户类型");
					return false;
				}
			} else {
				this.role = this.roles[0].roleName;
				this.loginForm.tableName = this.roles[0].tableName;
			}
			if (!this.loginForm.username) {
				this.$message.error("请输入用户名");
				return;
			}
			if (!this.loginForm.password) {
				this.$message.error("请输入密码");
				return;
			}

			this.loginPost(formName)
		},
		loginPost(formName) {
			this.$refs[formName].validate((valid) => {
				if (valid) {
					this.$http.get(`${this.loginForm.tableName}/login`, {params: this.loginForm}).then(res => {
						if (res.data.code === 0) {
							localStorage.setItem('frontToken', res.data.token);
							localStorage.setItem('UserTableName', this.loginForm.tableName);
							localStorage.setItem('username', this.loginForm.username);
							localStorage.setItem('frontSessionTable', this.loginForm.tableName);
							localStorage.setItem('frontRole', this.role);
							localStorage.setItem('keyPath', 0);
							this.$router.push('/');
							this.$message({
								message: '登录成功',
								type: 'success',
								duration: 1500,
							});
						} else {
							this.$message.error(res.data.msg);
						}
					});
				} else {
					return false;
				}
			});
		},
    }
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.login-container {
		background-repeat: no-repeat;
		background-size: cover !important;
		background-position: center center;
		background: url(http://127.0.0.1:8081/PetAdoptionSystem/upload/bg.jpg);
		display: flex;
		width: 100%;
		min-height: 100vh;
		justify-content: center;
		align-items: center;
		position: relative;
		.login_form {
			background: rgba(255, 255, 255, 0.95);
			backdrop-filter: blur(10px);
			border-radius: 20px;
			padding: 50px 40px;
			margin: 0;
			box-shadow: 0 20px 60px rgba(255, 140, 66, 0.3);
			width: 480px;
			min-height: auto;
			position: relative;
			z-index: 10;
			border: 1px solid rgba(255, 255, 255, 0.2);
			overflow: hidden;

			&::before {
				content: '';
				position: absolute;
				top: 0;
				left: 0;
				right: 0;
				height: 4px;
				background: linear-gradient(90deg, #FF8C42 0%, #FFB366 50%, #FF8C42 100%);
			}
			.login_form2 {
				display: flex;
				width: 100%;
				flex-wrap: wrap;

				.title-container {
					text-align: center;
					margin-bottom: 40px;
					width: 100%;
					position: relative;

					&::before {
						content: '🐾';
						font-size: 48px;
						display: block;
						margin-bottom: 16px;
						animation: bounce 2s infinite;
					}

					.login-title {
						margin: 0;
						color: #333;
						background: none;
						font-weight: 700;
						width: 100%;
						font-size: 28px;
						line-height: 1.2;
						text-align: center;
					}

					.subtitle {
						color: #666;
						font-size: 14px;
						margin: 8px 0 0 0;
						opacity: 0.8;
					}
				}
				.list-item {
					margin-bottom: 24px;
					width: 100%;
					display: flex;
					flex-direction: column;

					.lable {
						color: #333;
						font-size: 14px;
						font-weight: 500;
						margin-bottom: 8px;
						display: flex;
						align-items: center;
						gap: 8px;

						i {
							font-size: 18px;
							color: #FF8C42;
						}
					}
					input {
						width: 100%;
						height: 48px;
						border: 1px solid #E0E0E0;
						border-radius: 12px;
						padding: 0 16px;
						font-size: 14px;
						transition: all 0.3s;
						background: rgba(255, 255, 255, 0.9);

						&:focus {
							border-color: #FF8C42;
							box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
							outline: none;
						}

						&::placeholder {
							color: #999;
						}
					}

					.password-box {
						position: relative;
						width: 100%;

						input {
							width: 100%;
							height: 48px;
							border: 1px solid #E0E0E0;
							border-radius: 12px;
							padding: 0 48px 0 16px;
							font-size: 14px;
							transition: all 0.3s;
							background: rgba(255, 255, 255, 0.9);

							&:focus {
								border-color: #FF8C42;
								box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
								outline: none;
							}
						}

						.iconfont {
							position: absolute;
							right: 16px;
							top: 50%;
							transform: translateY(-50%);
							color: #666;
							font-size: 20px;
							cursor: pointer;
							transition: all 0.3s;

							&:hover {
								color: #FF8C42;
							}
						}
					}
				}
				.select {
					margin-bottom: 24px;
					width: 100%;
					display: flex;
					flex-direction: column;

					.lable {
						color: #333;
						font-size: 14px;
						font-weight: 500;
						margin-bottom: 8px;
						display: flex;
						align-items: center;
						gap: 8px;

						i {
							font-size: 18px;
							color: #FF8C42;
						}
					}

					/deep/ .el-select {
						width: 100%;
					}

					/deep/ .el-select .el-input__inner {
						border: 1px solid #E0E0E0;
						border-radius: 12px;
						padding: 0 16px;
						color: #333;
						background: rgba(255, 255, 255, 0.9);
						font-size: 14px;
						height: 48px;
						transition: all 0.3s;

						&:focus {
							border-color: #FF8C42;
							box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
						}
					}

					/deep/ .el-select .el-input__inner::placeholder {
						color: #999;
					}
				}
				.list-btn {
					width: 100%;
					margin-top: 32px;

					.login_btn {
						width: 100%;
						height: 48px;
						border: none;
						border-radius: 12px;
						background: linear-gradient(135deg, #FF8C42 0%, #E67E22 100%);
						color: #fff;
						font-size: 16px;
						font-weight: 500;
						cursor: pointer;
						transition: all 0.3s;
						box-shadow: 0 4px 12px rgba(255, 140, 66, 0.3);
						position: relative;
						overflow: hidden;

						&::before {
							content: '';
							position: absolute;
							top: 0;
							left: -100%;
							width: 100%;
							height: 100%;
							background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
							transition: left 0.5s;
						}

						&:hover {
							transform: translateY(-2px);
							box-shadow: 0 8px 20px rgba(255, 140, 66, 0.4);

							&::before {
								left: 100%;
							}
						}

						&:active {
							transform: translateY(0);
						}
					}

					.list-btn2 {
						margin-top: 20px;
						display: flex;
						justify-content: space-between;
						align-items: center;
						width: 100%;

						.register_btn, .resetpwd_btn {
							color: #666;
							text-decoration: none;
							font-size: 14px;
							padding: 8px 16px;
							transition: all 0.3s;
							border-radius: 8px;

							&:hover {
								color: #FF8C42;
								background: rgba(255, 140, 66, 0.1);
							}
						}
					}
				}
			}
			.idea1 {
				background: red;
				display: none;
				width: 100%;
				height: 40px;
			}
			.idea2 {
				background: blue;
				display: none;
				width: 100%;
				height: 40px;
			}
		}

		// 添加背景遮罩
		&::before {
			content: '';
			position: absolute;
			top: 0;
			left: 0;
			right: 0;
			bottom: 0;
			background: rgba(0, 0, 0, 0.3);
			z-index: 1;
		}
	}

	// 动画定义
	@keyframes bounce {
		0%, 20%, 50%, 80%, 100% {
			transform: translateY(0);
		}
		40% {
			transform: translateY(-10px);
		}
		60% {
			transform: translateY(-5px);
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.login-container {
			padding: 20px;

			.login_form {
				width: 100%;
				max-width: 400px;
				padding: 40px 30px;

				.title-container {
					margin-bottom: 30px;

					&::before {
						font-size: 36px;
					}

					.login-title {
						font-size: 24px;
					}

					.subtitle {
						font-size: 12px;
					}
				}

				.list-btn {
					margin-top: 24px;

					.list-btn2 {
						flex-direction: column;
						gap: 10px;

						.register_btn, .resetpwd_btn {
							text-align: center;
						}
					}
				}
			}
		}
	}

	@media (max-width: 480px) {
		.login-container {
			.login_form {
				padding: 30px 20px;

				.title-container {
					margin-bottom: 24px;

					&::before {
						font-size: 32px;
					}

					.login-title {
						font-size: 20px;
					}
				}

				.list-item {
					margin-bottom: 20px;
				}
			}
		}
	}
</style>
