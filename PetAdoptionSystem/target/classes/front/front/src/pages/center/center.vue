<template>
	<div class="center-container">
		<!-- 页面头部 -->
		<div class="page-header">
			<div class="header-content">
				<h1 class="page-title">个人中心</h1>
				<p class="page-subtitle">Personal Center</p>
			</div>
			<div class="header-decoration"></div>
		</div>

		<!-- 主要内容区 -->
		<div class="main-content">
			<!-- 用户信息卡片 -->
			<div class="user-card">
				<div class="user-avatar">
					<img :src="sessionForm.touxiang ? baseUrl + sessionForm.touxiang : require('@/assets/avator.png')" alt="用户头像">
					<div class="avatar-edit">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6a2 2 0 0 1 2 2z"></path>
							<circle cx="12" cy="13" r="4"></circle>
						</svg>
					</div>
				</div>
				<div class="user-info">
					<h2 class="user-name">{{ sessionForm.xingming || '未设置姓名' }}</h2>
					<p class="user-account">账号：{{ sessionForm.zhanghao }}</p>
					<div class="user-stats">
						<div class="stat-item">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
								<circle cx="8.5" cy="7" r="4"></circle>
								<path d="M20 21v-2a4 4 0 0 0-4-4h-5.5"></path>
							</svg>
							<span>注册时间</span>
							<em>{{ formatDate(sessionForm.zhuceshijian) }}</em>
						</div>
						<div class="stat-item">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="11" width="18" height="10" rx="2" ry="2"></rect>
								<path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
							</svg>
							<span>用户状态</span>
							<em>活跃</em>
						</div>
					</div>
				</div>
			</div>

			<!-- 功能区域 -->
			<div class="features-section">
				<!-- 快捷功能 -->
				<div class="quick-actions">
					<div class="action-card" @click="handleQuickAction('modify')">
						<div class="action-icon">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
								<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-3.5-3.5a2.121 2.121 0 0 1 3-3L18.5 2.5"></path>
							</svg>
						</div>
						<h3>修改信息</h3>
						<p>更新个人资料</p>
					</div>
					<div class="action-card" @click="handleQuickAction('password')">
						<div class="action-icon">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
								<circle cx="12" cy="16" r="1"></circle>
								<path d="M7 11V7a5 5 0 0 1 9.9-1"></path>
							</svg>
						</div>
						<h3>修改密码</h3>
						<p>保障账户安全</p>
					</div>
					<div class="action-card" @click="handleQuickAction('publish')">
						<div class="action-icon">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
								<polyline points="14,2 14,8 20,8"></polyline>
								<line x1="16" y1="13" x2="8" y2="13"></line>
								<line x1="16" y1="17" x2="8" y2="17"></line>
							</svg>
						</div>
						<h3>我的发布</h3>
						<p>查看发布内容</p>
					</div>
					<div class="action-card" @click="handleQuickAction('favorite')">
						<div class="action-icon">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
							</svg>
						</div>
						<h3>我的收藏</h3>
						<p>管理收藏内容</p>
					</div>
				</div>
			</div>

			<!-- 详细功能标签页 -->
			<div class="tabs-container">
				<el-tabs v-model="activeTab" @tab-click="handleTabClick" class="custom-tabs">
					<!-- 个人中心标签页 -->
					<el-tab-pane label="个人资料" name="profile">
						<div class="tab-content profile-content">
							<div class="info-grid">
								<!-- 左侧列 -->
								<div class="info-column">
									<div class="info-card">
										<h4>基本信息</h4>
										<el-form :model="sessionForm" :rules="rules" ref="sessionForm" label-width="100px">
											<el-form-item label="账号" prop="zhanghao">
												<el-input v-model="sessionForm.zhanghao" placeholder="账号" readonly>
													<template #prefix>
														<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
															<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
															<circle cx="8.5" cy="7" r="4"></circle>
															<path d="M20 21v-2a4 4 0 0 0-4-4h-5.5"></path>
														</svg>
													</template>
												</el-input>
											</el-form-item>
											<el-form-item label="姓名" prop="xingming">
												<el-input v-model="sessionForm.xingming" placeholder="请输入姓名">
													<template #prefix>
														<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
															<path d="M20 21v-2a4 4 0 0 0-4-4H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
															<circle cx="12" cy="7" r="4"></circle>
														</svg>
													</template>
												</el-input>
											</el-form-item>
											<el-form-item label="性别" prop="xingbie">
												<el-select v-model="sessionForm.xingbie" placeholder="请选择性别" style="width: 100%">
													<el-option v-for="(item, index) in dynamicProp.xingbie" :key="index" :label="item" :value="item">
														<template #default="{ item }">
															<span>{{ item }}</span>
														</template>
													</el-option>
												</el-select>
											</el-form-item>
										</el-form>
									</div>
								</div>

								<!-- 右侧列 -->
								<div class="info-column">
									<div class="info-card">
										<h4>联系方式</h4>
										<el-form :model="sessionForm" :rules="rules" label-width="100px">
											<el-form-item label="手机" prop="shouji">
												<el-input v-model="sessionForm.shouji" placeholder="请输入手机号">
													<template #prefix>
														<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
															<path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
														</svg>
													</template>
												</el-input>
											</el-form-item>
											<el-form-item label="邮箱" prop="youxiang">
												<el-input v-model="sessionForm.youxiang" placeholder="请输入邮箱">
													<template #prefix>
														<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
															<path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
															<polyline points="22,6 12,13 2,6"></polyline>
														</svg>
													</template>
												</el-input>
											</el-form-item>
										</el-form>
									</div>

									<div class="info-card">
										<h4>账户安全</h4>
										<el-form :model="sessionForm" label-width="100px">
											<el-form-item label="注册时间">
												<el-date-picker
													v-model="sessionForm.zhuceshijian"
													type="datetime"
													placeholder="注册时间"
													disabled
													style="width: 100%">
												</el-date-picker>
											</el-form-item>
											<el-form-item label="头像">
												<file-upload
													tip="点击上传头像"
													action="file/upload"
													:limit="1"
													:multiple="true"
													:fileUrls="sessionForm.touxiang ? sessionForm.touxiang : ''"
													@change="handleAvatarSuccess"
													accept="image/*">
												</file-upload>
											</el-form-item>
										</el-form>
									</div>
								</div>
							</div>

							<!-- 操作按钮 -->
							<div class="form-actions">
								<el-button type="primary" @click="onSubmit('sessionForm')" class="submit-btn">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11a5 5 0 0 1 5 5v2"></path>
										<polyline points="17 8 12 3 7 8"></polyline>
										<line x1="12" y1="3" x2="12" y2="15"></line>
									</svg>
									保存修改
								</el-button>
								<el-button @click="logout" class="logout-btn">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
										<polyline points="7 9 12 14 17 9"></polyline>
									</svg>
									退出登录
								</el-button>
							</div>
						</div>
					</el-tab-pane>

					<!-- 修改密码标签页 -->
					<el-tab-pane label="修改密码" name="password">
						<div class="tab-content password-content">
							<div class="password-form">
								<el-form :model="passwordForm" :rules="passwordRules" ref="passwordForm" label-width="120px">
									<div class="password-steps">
										<div class="step" :class="{ active: passwordStep >= 1, completed: passwordStep > 1 }">
											<span class="step-number">1</span>
											<span class="step-text">验证原密码</span>
										</div>
										<div class="step-connector"></div>
										<div class="step" :class="{ active: passwordStep >= 2, completed: passwordStep > 2 }">
											<span class="step-number">2</span>
											<span class="step-text">设置新密码</span>
										</div>
										<div class="step-connector"></div>
										<div class="step" :class="{ active: passwordStep >= 3, completed: passwordStep > 3 }">
											<span class="step-number">3</span>
											<span class="step-text">确认完成</span>
										</div>
									</div>

									<el-form-item label="原密码" prop="password">
										<el-input type="password" v-model="passwordForm.password" placeholder="请输入原密码" show-password>
											<template #prefix>
												<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
													<rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
													<circle cx="12" cy="16" r="1"></circle>
													<path d="M7 11V7a5 5 0 0 1 9.9-1"></path>
												</svg>
											</template>
										</el-input>
									</el-form-item>
									<el-form-item label="新密码" prop="newpassword">
										<el-input type="password" v-model="passwordForm.newpassword" placeholder="请输入新密码" show-password>
											<template #prefix>
												<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
													<rect x="5" y="11" width="14" height="10" rx="2" ry="2"></rect>
													<circle cx="12" cy="16" r="1"></circle>
												</svg>
											</template>
										</el-input>
										<div class="password-tips">
											<p>密码长度至少8位，包含字母和数字</p>
										</div>
									</el-form-item>
									<el-form-item label="确认密码" prop="repassword">
										<el-input type="password" v-model="passwordForm.repassword" placeholder="请再次输入新密码" show-password>
											<template #prefix>
												<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
													<rect x="5" y="11" width="14" height="10" rx="2" ry="2"></rect>
													<circle cx="12" cy="16" r="1"></circle>
												</svg>
											</template>
										</el-input>
									</el-form-item>

									<el-form-item>
										<el-button type="primary" @click="updatePassword" class="submit-btn" :loading="passwordLoading">
											<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
												<path d="M9 12l2 2 4-4"></path>
												<path d="M21 12c-1 0-3-1-4 0l-5 5"></path>
												<path d="M12 9v4"></path>
											</svg>
											修改密码
										</el-button>
									</el-form-item>
								</el-form>
							</div>
						</div>
					</el-tab-pane>

					<!-- 动态菜单标签页 -->
					<el-tab-pane v-for="(item, index) in menuList"
						:key="index"
						v-if="hasBack(item.menu)"
						:label="item.child[0].menu"
						:name="item.child[0].tableName">
						<div class="tab-content">
							<p>{{ item.child[0].menu }} 功能页面</p>
						</div>
					</el-tab-pane>

					<!-- 我的发布标签页 -->
					<el-tab-pane label="我的发布" name="publish">
						<div class="tab-content">
							<p>您发布的所有内容将在这里显示</p>
						</div>
					</el-tab-pane>

					<!-- 我的收藏标签页 -->
					<el-tab-pane label="我的收藏" name="favorite">
						<div class="tab-content">
							<p>您收藏的所有内容将在这里显示</p>
						</div>
					</el-tab-pane>
				</el-tabs>
			</div>
		</div>
	</div>
</template>

<script>
	import config from '@/config/config';
	import menu from '@/config/menu';
	import Vue from 'vue';
	export default {
		//数据集合
		data() {
			return {
				activeTab: 'profile',
				passwordStep: 1,
				passwordLoading: false,
				baseUrl: config.baseUrl,
				sessionForm: {},
				passwordForm: {
					password: '',
					newpassword: '',
					repassword: '',
				},
				passwordRules: {
					password: [
						{ required: true, message: "请输入原密码", trigger: "blur" }
					],
					newpassword: [
						{ required: true, message: "请输入新密码", trigger: "blur" },
						{ min: 8, message: "密码长度不能少于8位", trigger: "blur" }
					],
					repassword: [
						{ required: true, message: "请再次输入新密码", trigger: "blur" },
						{ validator: this.validateConfirmPassword, trigger: "blur" }
					]
				},
				rules: {
					xingming: [
						{ required: true, message: '请输入姓名', trigger: 'blur' }
					],
					shouji: [
						{ required: false, validator: this.$validate.isMobile, trigger: 'blur' }
					],
					youxiang: [
						{ required: false, type: 'email', message: '请输入正确的邮箱格式', trigger: 'blur' }
					]
				},
				menuList: [],
				userTableName: localStorage.getItem('UserTableName'),
				dynamicProp: {},
			}
		},
		created() {
			// 初始化菜单
			let menus = menu.list()
			for(let x in menus){
				if(menus[x].tableName == this.userTableName){
					for(let i in menus[x].backMenu){
						if(menus[x].backMenu[i].menu=='考试管理'){
							menus[x].backMenu.splice(i,1)
						}
					}
					this.menuList = menus[x].backMenu
				}
			}

			// 初始化表单数据
			this.initFormData()

			// 获取用户信息
			this.sessionForm = JSON.parse(localStorage.getItem('sessionForm'))
		},
		methods: {
			// 初始化表单数据
			initFormData() {
				if ('yonghu' == this.userTableName) {
					this.$set(this.sessionForm, 'zhanghao', null);
					this.$set(this.sessionForm, 'mima', null);
					this.$set(this.sessionForm, 'xingming', null);
					this.$set(this.sessionForm, 'xingbie', null);
					this.$set(this.sessionForm, 'shouji', null);
					this.$set(this.sessionForm, 'youxiang', null);
					this.$set(this.sessionForm, 'touxiang', null);
					this.$set(this.sessionForm, 'zhuceshijian', null);
					this.$set(this.sessionForm, 'pquestion', null);
					this.$set(this.sessionForm, 'panswer', null);
					this.$set(this.sessionForm, 'status', null);
				}

				// 设置动态数据
				if ('yonghu' == this.userTableName) {
					this.dynamicProp.xingbie = '男,女'.split(',');
				}

				// 设置验证规则
				if ('yonghu' == this.userTableName && !this.rules['zhanghao']) {
					this.$set(this.rules, 'zhanghao', [{ required: true, message: '请输入账号', trigger: 'blur' }]);
				}
				if ('yonghu' == this.userTableName && !this.rules['mima']) {
					this.$set(this.rules, 'mima', [{ required: true, message: '请输入密码', trigger: 'blur' }]);
				}
				if ('yonghu' == this.userTableName) {
					this.$set(this.rules, 'shouji', [{ required: false, validator: this.$validate.isMobile, trigger: 'blur' }]);
					this.$set(this.rules, 'status', [{ required: false, validator: this.$validate.isIntNumer, trigger: 'blur' }]);
				}
			},

			// 格式化日期
			formatDate(date) {
				if (!date) return '未设置';
				const d = new Date(date);
				return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
			},

			// 快捷操作处理
			handleQuickAction(type) {
				switch(type) {
					case 'modify':
						this.activeTab = 'profile';
						break;
					case 'password':
						this.activeTab = 'password';
						break;
					case 'publish':
						this.$router.push('/index/myForumList');
						break;
					case 'favorite':
						localStorage.setItem('storeupType', 1);
						this.$router.push('/index/storeup');
						break;
				}
			},

			// 处理标签页切换
			handleTabClick(tab) {
				switch(tab.name) {
					case 'profile':
						// 个人资料
						break;
					case 'password':
						this.passwordForm = {
							password: '',
							newpassword: '',
							repassword: '',
						};
						this.passwordStep = 1;
						break;
					case 'publish':
						this.$router.push('/index/myForumList');
						break;
					case 'favorite':
						localStorage.setItem('storeupType', 1);
						this.$router.push('/index/storeup');
						break;
					default:
						// 动态菜单
						this.$router.push(`/index/${tab.name}?centerType=1`);
				}
			},

			// 验证确认密码
			validateConfirmPassword(rule, value, callback) {
				if (value !== this.passwordForm.newpassword) {
					callback(new Error('两次输入的密码不一致'));
				} else {
					callback();
				}
			},

			// 保存表单数据到本地存储
			saveSession() {
				localStorage.setItem('sessionForm', JSON.stringify(this.sessionForm));
			},

			// 提交个人信息表单
			onSubmit(formName) {
				if(`yonghu` == this.userTableName && this.sessionForm.touxiang != null) {
					this.sessionForm.touxiang = this.sessionForm.touxiang.replace(new RegExp(this.$config.baseUrl,"g"), "");
				}

				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.$http.post(this.userTableName + '/update', this.sessionForm).then(res => {
							if (res.data.code == 0) {
								this.saveSession();
								this.$message({
									message: '更新成功',
									type: 'success',
									duration: 1500
								});
							}
						});
					} else {
						return false;
					}
				});
			},

			// 处理头像上传成功
			handleAvatarSuccess(fileUrls) {
				this.sessionForm.touxiang = fileUrls;
			},

			// 修改密码
			async updatePassword() {
				this.$refs["passwordForm"].validate(async valid => {
					if (valid) {
						this.passwordLoading = true;

						var password = "";
						if (this.sessionForm.mima) {
							password = this.sessionForm.mima;
						} else if (this.sessionForm.password) {
							password = this.sessionForm.password;
						}

						// 验证原密码
						if (this.passwordForm.password != password) {
							this.$message.error("原密码错误");
							this.passwordLoading = false;
							return;
						}

						// 验证新密码
						if (this.passwordForm.newpassword != this.passwordForm.repassword) {
							this.$message.error("两次密码输入不一致");
							this.passwordLoading = false;
							return;
						}

						// 验证新密码与原密码不同
						if (this.passwordForm.newpassword == password) {
							this.$message.error("新密码不能与原密码相同！");
							this.passwordLoading = false;
							return;
						}

						// 更新密码
						this.sessionForm.password = this.passwordForm.newpassword;
						this.sessionForm.mima = this.passwordForm.newpassword;

						this.$http.post(`${this.userTableName}/update`, this.sessionForm).then(({data}) => {
							if (data && data.code === 0) {
								this.$message({
									message: "修改密码成功，下次登录系统生效",
									type: "success",
									duration: 1500
								});
								this.saveSession();
								this.passwordStep = 3;

								// 重置表单
								setTimeout(() => {
									this.passwordForm = {
										password: '',
										newpassword: '',
										repassword: ''
									};
								}, 1000);
							} else {
								this.$message.error(data.msg);
							}
							this.passwordLoading = false;
						});
					}
				})
			},

			// 退出登录
			logout() {
				this.$confirm('确定要退出登录吗？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					localStorage.clear();
					Vue.http.headers.common['Token'] = "";
					this.$router.push('/index/home');
					this.$message({
						message: '已安全退出',
						type: 'success',
						duration: 1500
					});
				}).catch(() => {
					// 用户取消操作
				});
			},

			// 检查是否有返回功能
			hasBack(name) {
				switch(name) {
					case '我的收藏管理':
						return false;
					default:
						return true;
				}
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	// 全局变量
	$primary-color: #FF8C42;
	$primary-light: #FFB366;
	$primary-dark: #E67E22;
	$white: #FFFFFF;
	$gray-light: #F5F5F5;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 12px;
	$success-color: #67C23A;
	$danger-color: #F56C6C;

	// Element UI 按钮样式覆盖
	:deep(.el-button--primary) {
		background-color: $primary-color !important;
		border-color: $primary-color !important;

		&:hover,
		&:focus,
		&:active {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
		}

		&.is-active,
		&:active:focus {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
		}
	}

	.center-container {
		max-width: 1200px;
		margin: 0 auto;
		padding: 40px 20px;
		background: $gray-light;
		min-height: 100vh;

		// 页面头部
		.page-header {
			display: flex;
			align-items: center;
			justify-content: space-between;
			margin-bottom: 40px;
			position: relative;
			padding: 30px 40px;
			background: $white;
			border-radius: $border-radius;
			box-shadow: $shadow;

			.header-content {
				.page-title {
					font-size: 32px;
					font-weight: 700;
					color: #333;
					margin: 0 0 8px 0;
				}
				.page-subtitle {
					font-size: 16px;
					color: $gray-text;
					margin: 0;
				}
			}

			.header-decoration {
				width: 200px;
				height: 4px;
				background: linear-gradient(90deg, $primary-color, $primary-light);
				border-radius: 2px;
			}
		}

		// 主要内容区
		.main-content {
			gap: 30px;

			// 用户信息卡片
			.user-card {
				display: flex;
				gap: 30px;
				padding: 30px;
				background: $white;
				border-radius: $border-radius;
				box-shadow: $shadow;

				.user-avatar {
					position: relative;
					width: 120px;
					height: 120px;
					flex-shrink: 0;

					img {
						width: 100%;
						height: 100%;
						border-radius: 50%;
						object-fit: cover;
						border: 4px solid $white;
						box-shadow: $shadow;
					}

					.avatar-edit {
						position: absolute;
						bottom: -5px;
						right: -5px;
						width: 32px;
						height: 32px;
						background: $primary-color;
						border-radius: 50%;
						display: flex;
						align-items: center;
						justify-content: center;
						cursor: pointer;
						box-shadow: $shadow;
						transition: all 0.3s ease;

						svg {
							width: 16px;
							height: 16px;
							color: $white;
						}

						&:hover {
							background: $primary-dark;
							transform: scale(1.1);
						}
					}
				}

				.user-info {
					flex: 1;
					display: flex;
					flex-direction: column;
					justify-content: center;

					.user-name {
						font-size: 24px;
						font-weight: 600;
						color: #333;
						margin: 0 0 8px 0;
					}

					.user-account {
						font-size: 14px;
						color: $gray-text;
						margin: 0 0 20px 0;
					}

					.user-stats {
						display: flex;
						gap: 30px;

						.stat-item {
							display: flex;
							flex-direction: column;
							gap: 4px;

							svg {
								width: 20px;
								height: 20px;
								color: $primary-color;
							}

							span {
								font-size: 12px;
								color: $gray-text;
							}

							em {
								font-size: 14px;
								font-weight: 500;
								color: #333;
								font-style: normal;
							}
						}
					}
				}
			}

			// 功能区域
			.features-section {
				.quick-actions {
					display: grid;
					grid-template-columns: repeat(4, 1fr);
					gap: 20px;

					.action-card {
						background: $white;
						border-radius: $border-radius;
						padding: 24px;
						text-align: center;
						cursor: pointer;
						transition: all 0.3s ease;
						border: 1px solid $gray-border;
						box-shadow: 0 1px 4px rgba(0,0,0,0.05);

						&:hover {
							transform: translateY(-5px);
							box-shadow: $shadow-hover;
							border-color: $primary-color;
						}

						.action-icon {
							width: 48px;
							height: 48px;
							background: $gray-light;
							border-radius: 50%;
							display: flex;
							align-items: center;
							justify-content: center;
							margin: 0 auto 12px;

							svg {
								width: 24px;
								height: 24px;
								color: $primary-color;
							}
						}

						h3 {
							font-size: 16px;
							font-weight: 600;
							color: #333;
							margin: 0 0 4px 0;
						}

						p {
							font-size: 13px;
							color: $gray-text;
							margin: 0;
						}
					}
				}
			}

			// 标签页容器
			.tabs-container {
				background: $white;
				border-radius: $border-radius;
				box-shadow: $shadow;
				overflow: hidden;

				// 自定义标签页样式
				.custom-tabs {
					:deep(.el-tabs__header) {
						margin: 0;
						background: $white;
						border-bottom: 1px solid $gray-border;

						.el-tabs__nav {
							border: none;
							display: flex;
							flex-wrap: wrap;
							gap: 8px;
							padding: 20px;

							.el-tabs__item {
								padding: 0 24px;
								height: 44px;
								line-height: 44px;
								border: 1px solid $gray-border;
								border-radius: 8px;
								margin: 0;
								color: $gray-text;
								font-weight: 500;
								transition: all 0.3s ease;
								background: $white;

								&:hover {
									color: $primary-color;
									border-color: $primary-color;
								}

								&.is-active {
									color: $primary-color;
									border-color: $primary-color;
									background: rgba($primary-color, 0.1);
								}
							}
						}

						.el-tabs__active-bar {
							background: $primary-color;
						}
					}

					:deep(.el-tabs__content) {
						padding: 0;
						background: $white;
						height: auto;

						.el-tab-pane {
							padding: 40px;
						}
					}
				}

				// 标签页内容
				.tab-content {
					min-height: 400px;

					&.profile-content {
						.info-grid {
							display: grid;
							grid-template-columns: 1fr 1fr;
							gap: 30px;

							.info-column {
								display: flex;
								flex-direction: column;
								gap: 20px;
							}

							.info-card {
								background: $gray-light;
								border-radius: $border-radius;
								padding: 24px;

								h4 {
									font-size: 16px;
									font-weight: 600;
									color: #333;
									margin: 0 0 16px 0;
									padding-bottom: 12px;
									border-bottom: 1px solid $gray-border;
								}

								.el-form {
									.el-form-item {
										margin-bottom: 20px;

										.el-form-item__label {
											color: #333;
											font-weight: 500;
										}

										.el-input {
											.el-input__inner {
												border: 1px solid $gray-border;
												border-radius: 6px;
												transition: all 0.3s ease;

												&:focus {
													border-color: $primary-color;
												box-shadow: 0 0 0 2px rgba(255, 140, 66, 0.2);
												}
											}
										}

										.el-select {
											.el-input__inner {
												border: 1px solid $gray-border;
												border-radius: 6px;
											}
										}

										// 上传组件样式优化
										:deep(.upload-list) {
											.el-upload-list__item {
												border: 1px solid $gray-border;
												border-radius: 6px;
												width: 100px;
												height: 100px;

												.el-upload-list__item-thumbnail {
													width: 100px;
													height: 100px;
												}
											}
										}
									}
								}
							}
						}

						.form-actions {
							display: flex;
							justify-content: center;
							gap: 20px;
							margin-top: 40px;
							padding-top: 30px;
							border-top: 1px solid $gray-border;

							.submit-btn {
								background: $primary-color;
								color: $white;
								border: none;
								padding: 12px 32px;
								border-radius: 8px;
								font-size: 15px;
								font-weight: 500;
								transition: all 0.3s ease;

								svg {
									width: 16px;
									height: 16px;
									margin-right: 6px;
								}

								&:hover,
								&:focus,
								&:active {
									background: $primary-dark;
									border-color: $primary-dark;
								}

								&.is-active {
									background: $primary-dark;
									border-color: $primary-dark;
								}
							}

							.logout-btn {
								background: $danger-color;
								color: $white;
								border: none;
								padding: 12px 32px;
								border-radius: 8px;
								font-size: 15px;
								font-weight: 500;
								transition: all 0.3s ease;

								svg {
									width: 16px;
									height: 16px;
									margin-right: 6px;
								}

								&:hover {
									background: #D32F2F;
								}
							}
						}
					}

					&.password-content {
						.password-form {
							max-width: 500px;
							margin: 0 auto;

							.password-steps {
								display: flex;
								align-items: center;
								justify-content: center;
								margin-bottom: 40px;
								gap: 0;

								.step {
									display: flex;
									flex-direction: column;
									align-items: center;
									gap: 8px;

									.step-number {
										width: 32px;
										height: 32px;
										border-radius: 50%;
										background: $gray-border;
										color: $gray-text;
										display: flex;
										align-items: center;
										justify-content: center;
										font-weight: 600;
										transition: all 0.3s ease;
									}

									.step-text {
										font-size: 14px;
										color: $gray-text;
										font-weight: 500;
									}

									&.active .step-number {
										background: $primary-color;
										color: $white;
									}

									&.completed .step-number {
										background: $success-color;
										color: $white;
									}
								}

								.step-connector {
									width: 60px;
									height: 2px;
									background: $gray-border;
								}
							}

							.password-tips {
								background: rgba(255, 140, 66, 0.1);
								border: 1px solid rgba(255, 140, 66, 0.2);
								border-radius: 6px;
								padding: 12px;
								margin: -10px 0 20px 0;

								p {
									margin: 0;
									color: #8B6914;
									font-size: 13px;
								}
							}

							.el-form-item {
								margin-bottom: 24px;

								.el-form-item__label {
									color: #333;
									font-weight: 500;
								}

								.el-input {
									.el-input__inner {
										border: 1px solid $gray-border;
										border-radius: 6px;
										transition: all 0.3s ease;

										&:focus {
											border-color: $primary-color;
											box-shadow: 0 0 0 2px rgba(255, 140, 66, 0.2);
										}
									}
								}
							}

							.submit-btn {
								width: 100%;
								background: $primary-color;
								color: $white;
								border: none;
								padding: 12px;
								border-radius: 8px;
								font-size: 15px;
								font-weight: 500;
								transition: all 0.3s ease;

								svg {
									width: 16px;
									height: 16px;
									margin-right: 6px;
								}

								&:hover,
								&:focus,
								&:active {
									background: $primary-dark;
									border-color: $primary-dark;
								}

								&.is-active {
									background: $primary-dark;
									border-color: $primary-dark;
								}
							}
						}
					}
				}
			}
		}

		// 响应式设计
		@media (max-width: 1200px) {
			.main-content .features-section .quick-actions {
				grid-template-columns: repeat(2, 1fr);
			}
		}

		@media (max-width: 768px) {
			.center-container {
				padding: 20px 10px;
			}

			.page-header {
				flex-direction: column;
				gap: 15px;
				text-align: center;
				padding: 20px;

				.header-decoration {
					display: none;
				}
			}

			.main-content {
				.user-card {
					flex-direction: column;
					align-items: center;
					gap: 20px;

					.user-info {
						text-align: center;
						align-items: center;
					}

					.user-stats {
						justify-content: center;
					}
				}

				.features-section .quick-actions {
					grid-template-columns: repeat(2, 1fr);
				}

				.tabs-container .profile-content .info-grid {
					grid-template-columns: 1fr;
				}
			}
		}

		@media (max-width: 480px) {
			.features-section .quick-actions {
				grid-template-columns: 1fr;
			}
		}
	}
</style>