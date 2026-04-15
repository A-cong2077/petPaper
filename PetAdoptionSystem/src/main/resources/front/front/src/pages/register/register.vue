<template>
	<div>

		<div class="container">
			<el-form class='rgs-form animate__animated animate__' v-if="pageFlag=='security1'">
				<div class="rgs-form2">
					<div class="title">找回密码</p></div>
					<el-form-item class="list-item" prop="username">
						<div class="label">
							<i class="el-icon-user"></i>
							账号：
						</div>
						<el-input v-model="forgetForm.username" placeholder="请您输入账号" />
					</el-form-item>
					<div class="register-btn">
						<div class="register-btn1">
							<el-button class="register_btn" type="primary" @click="getSecurity()">下一步</el-button>
						</div>
						<div class="register-btn2">
							<router-link class="has_btn" to="/login">已有账号，直接登录</router-link>
						</div>
					</div>
				</div>
				<div class="idea1"></div>
				<div class="idea2"></div>
			</el-form>
			<el-form class='rgs-form animate__animated animate__' v-if="pageFlag=='security2'">
				<div class="rgs-form2">
					<div class="title">找回密码</p></div>
					<el-form-item class="list-item" prop="pquestion">
						<div class="label">
							<i class="el-icon-question"></i>
							密保问题：
						</div>
						<el-input readonly v-model="registerForm.pquestion" placeholder="密保问题" />
					</el-form-item>
					<el-form-item class="list-item" prop="myanswer">
						<div class="label">
							<i class="el-icon-key"></i>
							密保答案：
						</div>
						<el-input v-model="registerForm.myanswer" placeholder="请您输入密保答案" />
					</el-form-item>
					<div class="register-btn">
						<div class="register-btn1">
							<el-button class="register_btn" type="primary" @click="validateSecurity()">下一步</el-button>
						</div>
						<div class="register-btn2">
							<router-link class="has_btn" to="/login">已有账号，直接登录</router-link>
						</div>
					</div>
				</div>
				<div class="idea1"></div>
				<div class="idea2"></div>
			</el-form>
			<el-form class='rgs-form animate__animated animate__' v-if="pageFlag=='security3'">
				<div class="rgs-form2">
					<div class="title">找回密码</p></div>
					<el-form-item class="list-item" prop="newpassword">
						<div class="label">
							<i class="el-icon-lock"></i>
							新密码：
						</div>
						<el-input v-model="registerForm.newpassword" type="password" placeholder="请您输入新密码" />
					</el-form-item>
					<el-form-item class="list-item" prop="repassword">
						<div class="label">
							<i class="el-icon-lock"></i>
							确认密码：
						</div>
						<el-input v-model="registerForm.repassword" type="password" placeholder="请您确认密码" />
					</el-form-item>
					<div class="register-btn">
						<div class="register-btn1">
							<el-button class="register_btn" type="primary" @click="updatePassword()">修改密码</el-button>
						</div>
						<div class="register-btn2">
							<router-link class="has_btn" to="/login">已有账号，直接登录</router-link>
						</div>
					</div>
				</div>
				<div class="idea1"></div>
				<div class="idea2"></div>
			</el-form>
			<el-form class='rgs-form animate__animated animate__' v-if="pageFlag=='register'" ref="registerForm" :model="registerForm" :rules="rules">
				<div class="rgs-form2">
					<div class="title">宠物领养管理系统</p></div>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="zhanghao">
						<div class="label" :class="changeRules('zhanghao')?'required':''">
							<i class="el-icon-user"></i>
							账号：
						</div>
						<el-input v-model="registerForm.zhanghao"  placeholder="请输入账号" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="mima">
						<div class="label" :class="changeRules('mima')?'required':''">
							<i class="el-icon-lock"></i>
							密码：
						</div>
						<el-input v-model="registerForm.mima" type="password" placeholder="请输入密码" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="mima2">
						<div class="label" :class="changeRules('mima')?'required':''">
							<i class="el-icon-lock"></i>
							确认密码：
						</div>
						<el-input v-model="registerForm.mima2" type="password" placeholder="请再次输入密码" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="xingming">
						<div class="label" :class="changeRules('xingming')?'required':''">
							<i class="el-icon-user-solid"></i>
							姓名：
						</div>
						<el-input v-model="registerForm.xingming"  placeholder="请输入姓名" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="xingbie">
						<div class="label" :class="changeRules('xingbie')?'required':''">
							<i class="el-icon-male"></i>
							性别：
						</div>
						<el-select v-model="registerForm.xingbie" placeholder="请选择性别" >
							<el-option
								v-for="(item,index) in yonghuxingbieOptions"
								:key="index"
								:label="item"
								:value="item">
							</el-option>
						</el-select>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="shouji">
						<div class="label" :class="changeRules('shouji')?'required':''">
							<i class="el-icon-phone"></i>
							手机：
						</div>
						<el-input v-model="registerForm.shouji"  placeholder="请输入手机" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="youxiang">
						<div class="label" :class="changeRules('youxiang')?'required':''">
							<i class="el-icon-message"></i>
							邮箱：
						</div>
						<el-input v-model="registerForm.youxiang"  placeholder="请输入邮箱" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="touxiang">
						<div class="label" :class="changeRules('touxiang')?'required':''">
							<i class="el-icon-picture"></i>
							头像：
						</div>
						<file-upload
							tip="点击上传头像"
							action="file/upload"
							:limit="1"
							:multiple="true"
							:fileUrls="registerForm.touxiang?registerForm.touxiang:''"
							@change="yonghutouxiangUploadChange"
						></file-upload>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="pquestion">
						<div class="label" :class="changeRules('pquestion')?'required':''">
							<i class="el-icon-question"></i>
							密保问题：
						</div>
						<el-input v-model="registerForm.pquestion"  placeholder="请输入密保问题" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='yonghu'" prop="panswer">
						<div class="label" :class="changeRules('panswer')?'required':''">
							<i class="el-icon-key"></i>
							密保答案：
						</div>
						<el-input v-model="registerForm.panswer"  placeholder="请输入密保答案" />
					</el-form-item>
					<div class="register-btn">
						<div class="register-btn1">
							<el-button class="register_btn" type="primary" @click="submitForm('registerForm')">注册</el-button>
						</div>
						<div class="register-btn2">
							<router-link class="has_btn" to="/login">已有账号，直接登录</router-link>
						</div>
					</div>
				</div>
				<div class="idea1"></div>
				<div class="idea2"></div>
			</el-form>
		</div>
	</div>
</div>
</template>

<script>
	import 'animate.css';

export default {
    //数据集合
    data() {
		return {
            pageFlag : '',
			tableName: '',
			registerForm: {},
			forgetForm: {},
			rules: {},
			requiredRules: {},
            yonghuxingbieOptions: [],
		}
    },
	mounted() {
		if(this.$route.query.pageFlag=='register'){
			this.tableName = this.$route.query.role;
			if(this.tableName=='yonghu'){
				this.registerForm = {
					zhanghao: '',
					mima: '',
					mima2: '',
					xingming: '',
					xingbie: '',
					shouji: '',
					youxiang: '',
					touxiang: '',
					zhuceshijian: this.getCurDateTime(),
					pquestion: '',
					panswer: '',
					status: '',
				}
			}
			if ('yonghu' == this.tableName) {
				this.rules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }];
				this.requiredRules.zhanghao = [{ required: true, message: '请输入账号', trigger: 'blur' }]
			}
			if ('yonghu' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }];
				this.requiredRules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			this.yonghuxingbieOptions = "男,女".split(',');
			if ('yonghu' == this.tableName) {
				this.rules.shouji = [{ required: true, validator: this.$validate.isMobile, trigger: 'blur' }];
			}
			this.registerForm.zhuceshijian = this.getCurDateTime();
			if(`yonghu` == this.tableName){
				this.rules.pquestion = [{ required: true, message: '请输入密保问题', trigger: 'blur' }];
				this.requiredRules.pquestion = [{ required: true, message: '请输入密保问题', trigger: 'blur' }]
			}
			if(`yonghu` == this.tableName){
				this.rules.panswer = [{ required: true, message: '请输入密保答案', trigger: 'blur' }];
				this.requiredRules.panswer = [{ required: true, message: '请输入密保答案', trigger: 'blur' }]
			}
			if ('yonghu' == this.tableName) {
				this.rules.status = [{ required: true, validator: this.$validate.isIntNumer, trigger: 'blur' }];
			}
		}
	},
    created() {
		this.pageFlag = this.$route.query.pageFlag;
    },
    //方法集合
    methods: {
		changeRules(name){
			if(this.requiredRules[name]){
				return true
			}
			return false
		},
		// 获取uuid
		getUUID () {
			return new Date().getTime();
		},
        // 下二随
		yonghutouxiangUploadChange(fileUrls) {
			this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
		},

		// 多级联动参数


//获取密保问题
		getSecurity(){
			this.tableName = 'yonghu'
			if(!this.tableName) {
				this.$message.error("请选择角色");
				return false
			}
			if(!this.forgetForm.username){
				this.$message.error("请输入账号");
				return false
			}
			this.$http({
				url: this.tableName+`/security?username=` + this.forgetForm.username,
				method: "get",
			}).then(({
				data
			}) => {
				if (data.data && data.code === 0) {
					this.registerForm = data.data;
					this.pageFlag="security2"
				} else {
					if(!data.data) {
						this.$message.error("用户不存在");
					} else {
						this.$message.error(data.msg);
					}
				}
			});
		},
		//验证密保问题
		validateSecurity(){
			let that = this
			if(this.registerForm.panswer!=this.registerForm.myanswer){
				this.$message.error("答案输入不正确");
				return false
			}
			this.$message.success("答案正确");
			setTimeout(()=>{
				this.pageFlag="security3";
			},1000)
		},
		// 修改密码
		updatePassword() {
			if (!this.registerForm.newpassword) {
				this.$message.error("请输入新密码");
				return;
			}
			if (this.registerForm.newpassword != this.registerForm.repassword) {
				this.$message.error("两次密码输入不一致");
				return;
			}
			this.registerForm.mima = this.registerForm.newpassword;
			this.registerForm.password = this.registerForm.newpassword;
			this.$http.post(this.tableName+`/update`, this.registerForm).then(res => {
			  if (res.data.code === 0) {
				this.$message({
					message: "密码修改成功",
					type: "success",
					duration: 1500,
					onClose: () => {
					  this.$router.push('/login');
					}
				});
			  } else {
				this.$message.error(res.data.msg);
			  }
			});
		},
		submitForm(formName) {
			this.$refs[formName].validate((valid) => {
				if (valid) {
					var url=this.tableName+"/register";
					if(`yonghu` == this.tableName && this.registerForm.mima!=this.registerForm.mima2) {
						this.$message.error(`两次密码输入不一致`);
						return
					}
					this.$http.post(url, this.registerForm).then(res => {
						if (res.data.code === 0) {
							this.$message({
								message: '注册成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.$router.push('/login');
								}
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
		resetForm(formName) {
			this.$refs[formName].resetFields();
		}
    }
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.container {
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
		.rgs-form {
			background: rgba(255, 255, 255, 0.95);
			backdrop-filter: blur(10px);
			border-radius: 20px;
			padding: 30px;
			margin: 0;
			box-shadow: 0 20px 60px rgba(255, 140, 66, 0.3);
			width: 480px;
			max-height: 80vh;
			overflow-y: auto;
			position: relative;
			z-index: 10;
			border: 1px solid rgba(255, 255, 255, 0.2);

			&::before {
				content: '';
				position: absolute;
				top: 0;
				left: 0;
				right: 0;
				height: 4px;
				background: linear-gradient(90deg, #FF8C42 0%, #FFB366 50%, #FF8C42 100%);
			}
			.rgs-form2 {
				width: 100%;
				max-height: calc(80vh - 60px);
				overflow-y: auto;

				.title {
					text-align: center;
					margin-bottom: 20px;
					width: 100%;
					position: relative;

					&::before {
						content: '🐾';
						font-size: 48px;
						display: block;
						margin-bottom: 16px;
						animation: bounce 2s infinite;
					}

					margin: 0;
					color: #333;
					background: none;
					font-weight: 700;
					font-size: 28px;
					line-height: 1.2;
					text-align: center;
				}
				.list-item {
					margin-bottom: 16px;
					width: 100%;

					/deep/ .el-form-item__content {
						display: flex;
						flex-direction: column;

						.label {
							color: #333;
							font-size: 14px;
							font-weight: 500;
							margin-bottom: 8px;
							display: flex;
							align-items: center;
							gap: 8px;

							&.required::after {
								content: '*';
								color: #FF8C42;
								margin-left: 4px;
							}

							i {
								font-size: 18px;
								color: #FF8C42;
							}
						}
						.el-input {
							width: 100%;

							.el-input__inner {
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
						}
						.el-input-number {
							width: 100%;

							.el-input__inner {
								width: 100%;
								height: 48px;
								border: 1px solid #E0E0E0;
								border-radius: 12px;
								padding: 0 16px;
								font-size: 14px;
								transition: all 0.3s;
								background: rgba(255, 255, 255, 0.9);
								text-align: left;

								&:focus {
									border-color: #FF8C42;
									box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
									outline: none;
								}
							}

							.el-input-number__decrease,
							.el-input-number__increase {
								display: none;
							}
						}

						.el-select {
							width: 100%;

							.el-input__inner {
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
							}
						}
						.el-date-editor {
							width: 100%;

							.el-input__inner {
								width: 100%;
								height: 48px;
								border: 1px solid #E0E0E0;
								border-radius: 12px;
								padding: 0 16px 0 30px;
								font-size: 14px;
								transition: all 0.3s;
								background: rgba(255, 255, 255, 0.9);

								&:focus {
									border-color: #FF8C42;
									box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
									outline: none;
								}
							}
						}

						// 文件上传组件样式
						/deep/ .file-upload {
							.upload-demo {
								width: 100%;

								.el-upload {
									width: 100%;

									.el-upload-dragger {
										width: 100%;
										height: 120px;
										border: 2px dashed #E0E0E0;
										border-radius: 12px;
										background: rgba(255, 255, 255, 0.5);
										transition: all 0.3s;

										&:hover {
											border-color: #FF8C42;
											background: rgba(255, 140, 66, 0.05);
										}

										.el-icon-upload {
											font-size: 48px;
											color: #999;
											margin: 20px 0 16px;
										}

										.el-upload__text {
											color: #666;
											font-size: 14px;
										}

										.el-upload__tip {
											color: #999;
											font-size: 12px;
											margin-top: 8px;
										}
									}
								}
							}
						}
						.el-upload__tip {
							color: #666;
							font-size: 15px;
						}
						.emailInput {
							border: 0px solid #b0b0b0;
							border-radius: 0px 0 0 0px;
							padding: 0 10px;
							margin: 0;
							color: #606266;
							background: #fff;
							flex: 1;
							width: calc(100% - 0px);
							font-size: 15px;
							height: 40px;
						}
						.emailInput:focus {
							border: 0px solid #b0b0b0;
							border-radius: 0px 0 0 0px;
							padding: 0 10px;
							outline: none;
							color: #606266;
							width: calc(100% - 0px);
							font-size: 15px;
							height: 40px;
						}
						.el-btn {
							border: 0px solid #b0b0b0;
							cursor: pointer;
							border-radius: 0;
							padding: 0 10px;
							margin: 0;
							color: #fff;
							background: rgb(25, 190, 212);
							width: 110px;
							font-size: 15px;
							border-width: 0px 0px 0px 0;
							float: right;
							height: 40px;
						}
						.el-btn:hover {
						}
						
						.el-input__inner::placeholder {
							color: #999;
							font-size: 15px;
						}
						input::placeholder {
							color: #999;
							font-size: 15px;
						}
						.editor {
							border-radius: 8px;
							margin: 0 0 0 0px;
							background: #fff;
							width: calc(100% - 0px);
							height: auto;
						}
					}
				}
				.register-btn {
					margin-top: 20px;
					width: 100%;

					.register-btn1 {
						width: 100%;

						.register_btn {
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
							margin: 0;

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
					}

					.register-btn2 {
						margin-top: 20px;
						width: 100%;
						text-align: center;

						.has_btn {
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
		.container {
			padding: 20px;

			.rgs-form {
				width: 100%;
				max-width: 400px;
				padding: 30px 20px;

				.rgs-form2 {
					.title {
						margin-bottom: 16px;

						&::before {
							font-size: 36px;
						}

						font-size: 24px;
					}

					.register-btn {
						margin-top: 16px;

						.register-btn2 {
							margin-top: 16px;
						}
					}
				}
			}
		}
	}

	@media (max-width: 480px) {
		.container {
			.rgs-form {
				padding: 20px 15px;

				.rgs-form2 {
					.title {
						margin-bottom: 16px;

						&::before {
							font-size: 32px;
						}

						font-size: 20px;
					}

					.list-item {
						margin-bottom: 12px;
					}
				}
			}
		}
	}

	// 滚动条样式优化
	::-webkit-scrollbar {
		width: 6px;
	}

	::-webkit-scrollbar-track {
		background: rgba(255, 255, 255, 0.1);
		border-radius: 3px;
	}

	::-webkit-scrollbar-thumb {
		background: rgba(255, 140, 66, 0.3);
		border-radius: 3px;
		transition: background 0.3s;
	}

	::-webkit-scrollbar-thumb:hover {
		background: rgba(255, 140, 66, 0.5);
	}
</style>
