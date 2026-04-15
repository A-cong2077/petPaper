<template>
	<div class="discuss-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/discusschongwuxinxi?centerType=' + (centerType?'1':'0')"><a>{{item.name}}</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div v-if="centerType" class="back-section">
			<el-button class="back-btn" @click="backClick">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M19 12H5"></path>
					<path d="M12 19l-7-7 7-7"></path>
				</svg>
				返回
			</el-button>
		</div>

		<!-- 主要内容区 -->
		<div class="main-content">
			<!-- 评论详情 -->
			<div class="discuss-card">
				<div class="card-header">
					<div class="user-avatar">
						<img v-if="detail.avatarurl" :src="baseUrl + detail.avatarurl" alt="用户头像">
						<svg v-else viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
							<circle cx="12" cy="7" r="4"></circle>
						</svg>
					</div>
					<div class="user-info">
						<h2 class="username">{{detail.nickname || '匿名用户'}}</h2>
						<p class="publish-time">{{detail.addtime}}</p>
					</div>
					<div class="top-badge" v-if="detail.istop == 1">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
							<line x1="12" y1="9" x2="12" y2="13"></line>
							<line x1="12" y1="17" x2="12.01" y2="17"></line>
						</svg>
						<span>置顶</span>
					</div>
				</div>

				<div class="card-content">
					<div class="comment-content" v-html="detail.content"></div>
					<div class="reply-content" v-if="detail.reply">
						<h4 class="reply-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
							</svg>
							管理员回复
						</h4>
						<div class="reply-text" v-html="detail.reply"></div>
					</div>
				</div>

				<div class="card-footer">
					<div class="stats-info">
						<div class="stat-item">
							<svg viewBox="0 0 24 24" fill="none" stroke="#67C23A" stroke-width="2">
								<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
							</svg>
							<span>{{detail.thumbsupnum || 0}} 赞</span>
						</div>
						<div class="stat-item">
							<svg viewBox="0 0 24 24" fill="none" stroke="#F56C6C" stroke-width="2">
								<path d="M10 15V5a3 3 0 0 1 3-3l4 9v11h-4.28a2 2 0 0 0-2 1.7l-.38 2.5a2 2 0 0 1-2 1.3H7a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2z"></path>
							</svg>
							<span>{{detail.crazilynum || 0}} 踩</span>
						</div>
					</div>
					<div class="action-buttons">
						<el-button class="edit-btn" v-if="btnAuth('discusschongwuxinxi','修改')" @click="editClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
								<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
							</svg>
							修改
						</el-button>
						<el-button class="delete-btn" v-if="btnAuth('discusschongwuxinxi','删除')" @click="delClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="3 6 5 6 21 6"></polyline>
								<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
							</svg>
							删除
						</el-button>
					</div>
				</div>
			</div>

			<!-- 评论区 -->
			<div class="comment-section" v-if="tabsNum > 0">
				<el-tabs class="detail-tabs" v-model="activeName" type="border-card">
					<el-tab-pane label="评论" name="second">
						<!-- 发表评论表单 -->
						<el-form class="comment-form" :model="form" :rules="rules" ref="form">
							<el-form-item class="form-item" label="发表评论" prop="content">
								<editor
									myQuillEditor="content"
									v-model="form.content"
									class="editor"
									action="file/upload">
								</editor>
							</el-form-item>
							<el-form-item class="form-actions">
								<el-button class="submit-btn" type="primary" @click="submitForm('form')">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<line x1="22" y1="2" x2="11" y2="13"></line>
										<polygon points="22 2 15 22 11 13 2 9 22 2"></polygon>
									</svg>
									立即提交
								</el-button>
								<el-button class="reset-btn" @click="resetForm('form')">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<polyline points="23 4 23 10 17 10"></polyline>
										<polyline points="1 20 1 14 7 14"></polyline>
										<path d="M3.51 9a9 9 0 0 1 14.85-3.36L23 10M1 14l4.64 4.36A9 9 0 0 0 20.49 15"></path>
									</svg>
									重置
								</el-button>
							</el-form-item>
						</el-form>

						<!-- 评论列表 -->
						<div v-if="infoList.length" class="comment-list">
							<div class="comment-item" v-for="item in infoList" :key="item.id" @mouseenter="discussEnter(item.id)"
								@mouseleave="discussLeave">
								<div class="istop" v-if="item.istop">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
										<line x1="12" y1="9" x2="12" y2="13"></line>
										<line x1="12" y1="17" x2="12.01" y2="17"></line>
									</svg>
								</div>
								<div class="comment-user">
									<el-image v-if="item.avatarurl" :size="50" :src="baseUrl + item.avatarurl"></el-image>
									<el-image v-else :size="50" :src="require('@/assets/touxiang.png')"></el-image>
									<div class="user-name">{{item.nickname}}</div>
								</div>
								<div class="comment-content-box">
									<div class="ql-snow ql-editor" v-html="item.content"></div>
									<div class="comment-meta">
										<span class="comment-time">{{item.addtime}}</span>
									</div>
									<div class="zancai-box">
										<div v-if="!comcaiChange(item)" class="zan-item" :class="comzanChange(item)?'active':''" @click="comzanClick(item)">
											<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
												<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
											</svg>
											<span class="label">{{comzanChange(item)?'已赞':'赞'}}</span>
											<span class="num">({{item.thumbsupnum}})</span>
										</div>
										<div v-if="!comzanChange(item)" class="cai-item" :class="comcaiChange(item)?'active':''" @click="comcaiClick(item)">
											<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
												<path d="M10 15V5a3 3 0 0 1 3-3l4 9v11h-4.28a2 2 0 0 0-2 1.7l-.38 2.5a2 2 0 0 1-2 1.3H7a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2z"></path>
											</svg>
											<span class="label">{{comcaiChange(item)?'已踩':'踩'}}</span>
											<span class="num">({{item.crazilynum}})</span>
										</div>
									</div>
									<div class="comment-actions">
										<el-button class="del-btn" v-if="showIndex==item.id&&userid==item.userid" @click="discussDel(item.id)">删除</el-button>
									</div>
								</div>
								<div class="comment-reply" v-if="item.reply">
									<span class="reply-label">管理员回复：</span>
									<span class="ql-snow ql-editor" v-html="item.reply"></span>
								</div>
							</div>
						</div>

						<!-- 分页 -->
						<el-pagination
							background
							class="pagination"
							:page-size="pageSize"
							prev-text="上一页"
							next-text="下一页"
							:hide-on-single-page="false"
							:layout='["total","prev","pager","next","sizes","jumper"].join()'
							:total="total"
							@current-change="curChange"
							@prev-click="prevClick"
							@next-click="nextClick"
							@size-change="sizeChange"
							></el-pagination>
					</el-tab-pane>
				</el-tabs>
			</div>
		</div>
	</div>
</template>

<script>
	import axios from 'axios'
	import Swiper from "swiper";
	export default {
		//数据集合
		data() {
			return {
				tablename: 'discusschongwuxinxi',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '宠物信息评论表'
					}
				],
				title: '',
				detailBanner: [],
				userid: Number(localStorage.getItem('frontUserid')),
				id: 0,
				detail: {},
				tabsNum: 1,
				activeName: 'second',
				form: {
					content: '',
					userid: Number(localStorage.getItem('frontUserid')),
					nickname: localStorage.getItem('username'),
					avatarurl: '',
				},
				showIndex: -1,
				infoList: [],
				rules: {
					content: [
						{ required: true, message: '请输入内容', trigger: 'blur' }
					],
				},
				total: 1,
				pageSize: 10,
				totalPage: 1,
				buynumber: 1,
				centerType: false,
				storeupType: false,
				swiperBigUrl: null,
			}
		},
		created() {
			if(this.$route.query.centerType&&this.$route.query.centerType!=0) {
				this.centerType = true
			}
			if(this.$route.query.storeupType&&this.$route.query.storeupType!=0) {
				this.storeupType = true
			}

			this.init();
		},
		mounted() {
		},
		//方法集合
		methods: {
			swiperClick3(src) {
				this.swiperBigUrl = src
			},
			init() {
				this.id = this.$route.query.id
				this.baseUrl = this.$config.baseUrl;
				this.$http.get(this.tablename + '/detail/'  + this.id, {}).then(res => {
					if (res.data.code == 0) {
						this.detail = res.data.data;
						this.$forceUpdate();
						this.getDiscussList(1);
						if(localStorage.getItem('frontToken')){
						}

					}
					if (this.detailBanner.length) {
						if (this.detailBanner[0].substr(0,4)=='http') {
							this.swiperBigUrl = this.detailBanner[0]
						} else {
							this.swiperBigUrl = this.baseUrl + this.detailBanner[0]
						}
					}
				});
			},
			curChange(page) {
				this.getDiscussList(page);
			},
			prevClick(page) {
				this.getDiscussList(page);
			},
			nextClick(page) {
				this.getDiscussList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getDiscussList(1);
			},
			// 返回按钮
			backClick(){
				if(this.storeupType){
					history.back()
				}else{
					let params = {}
					if(this.centerType){
						params.centerType = 1
					}
					this.$router.push({path: '/index/discusschongwuxinxi', query: params});
				}
			},
			// 下载
			download(file ){
				if(!file) {
					this.$message({
						type: 'error',
						message: '文件不存在',
						duration: 1500,
					});
					return;
				}
				let arr = file.replace(new RegExp('upload/', "g"), "")
				axios.get(this.baseUrl + '/file/download?fileName=' + arr, {
					headers: {
						token: localStorage.getItem("frontToken")
					},
					responseType: "blob"
				}).then(({
					data
				}) => {
					const binaryData = [];
					binaryData.push(data);
					const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
						type: 'application/pdf;chartset=UTF-8'
					}))
					const a = document.createElement('a')
					a.href = objectUrl
					a.download = arr
					// a.click()
					// 下面这个写法兼容火狐
					a.dispatchEvent(new MouseEvent('click', {
						bubbles: true,
						cancelable: true,
						view: window
					}))
					window.URL.revokeObjectURL(data)
				},err=>{
					axios.get((location.href.split(this.$config.name).length>1 ? location.href.split(this.$config.name)[0] :'') + this.$config.name + '/file/download?fileName=' + arr, {
						headers: {
							token: localStorage.getItem("frontToken")
						},
						responseType: "blob"
					}).then(({
						data
					}) => {
						const binaryData = [];
						binaryData.push(data);
						const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
							type: 'application/pdf;chartset=UTF-8'
						}))
						const a = document.createElement('a')
						a.href = objectUrl
						a.download = arr
						// a.click()
						// 下面这个写法兼容火狐
						a.dispatchEvent(new MouseEvent('click', {
							bubbles: true,
							cancelable: true,
							view: window
						}))
						window.URL.revokeObjectURL(data)
					})
				})
			},
			getDiscussList(page) {
				this.$http.get('discussdiscusschongwuxinxi/list', {params: {page, limit: this.pageSize, refid: this.detail.id,sort: 'istop',order: 'desc'}}).then(res => {
					if (res.data.code == 0) {
						this.infoList = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
					}
				});
			},
			comzanChange(row){
				if(row.tuserids){
					let arr = row.tuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							return true
						}
					}
				}
				return false
			},
			comzanClick(row){
				if(!this.userid){
					return false
				}
				if(!this.comzanChange(row)){
					row.thumbsupnum++
					if(row.tuserids){
						row.tuserids = row.tuserids + ',' + this.userid
					}else {
						row.tuserids = String(this.userid)
					}
					this.$http.post('discussdiscusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('点赞成功')
					})
				}else {
					row.thumbsupnum--
					let arr = row.tuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							arr.splice(x,1)
						}
					}
					row.tuserids = arr.join(',')
					this.$http.post('discussdiscusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('取消成功')
					})
				}
			},
			comcaiChange(row){
				if(row.cuserids){
					let arr = row.cuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							return true
						}
					}
				}
				return false
			},
			comcaiClick(row){
				if(!this.userid){
					return false
				}
				if(!this.comcaiChange(row)){
					row.crazilynum++
					if(row.cuserids){
						row.cuserids = row.cuserids + ',' + this.userid
					}else {
						row.cuserids = String(this.userid)
					}
					this.$http.post('discussdiscusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('点踩成功')
					})
				}else {
					row.crazilynum--
					let arr = row.cuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							arr.splice(x,1)
						}
					}
					row.cuserids = arr.join(',')
					this.$http.post('discussdiscusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('取消成功')
					})
				}
			},
			discussEnter(index){
				this.showIndex = index
			},
			discussLeave(){
				this.showIndex = -1
			},
			discussDel(id){
				this.$confirm('是否删除此评论？').then(_ => {
					this.$http.post('discussdiscusschongwuxinxi/delete',[id]).then(res=>{
						if(res.data&&res.data.code==0){
							this.addDiscussNum(1)
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									this.getDiscussList(1);
								}
							});
						}
					})
				}).catch(_ => {});
			},
			submitForm(formName) {
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.form.refid = this.detail.id;
						this.form.avatarurl = localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'';
						this.$http.post('discussdiscusschongwuxinxi/add', this.form).then(rs2 => {
							if (rs2.data.code == 0) {
								this.form.content = '';
								this.addDiscussNum(2)
								this.getDiscussList(1);
								this.$message({
									type: 'success',
									message: '评论成功!',
									duration: 1500,
								});
							}
						});
					} else {
						return false;
					}
				});
			},
			resetForm(formName) {
				this.$refs[formName].resetFields();
			},
			addDiscussNum(type){
				if(type==2){
					this.detail.discussnum++
				}else if(type==1){
					if(this.detail.discussnum!=0){
						this.detail.discussnum--
					}else{
						this.detail.discussnum = 0
					}
				}
				this.$http.post('discusschongwuxinxi/update',this.detail).then(res=>{})
			},

			// 权限判断
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			// 修改
			editClick(){
				this.$router.push(`/index/discusschongwuxinxiAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此宠物信息评论表？') .then(_ => {
					this.$http.post('discusschongwuxinxi/delete', [this.detail.id]).then(async res => {
						if (res.data.code == 0) {
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									history.back()
								}
							});
						}
					});
				}).catch(_ => {});
			},
		},
		components: {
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
	$gray-bg: #FAFAFA;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 12px;
	$success-color: #67C23A;
	$warning-color: #E6A23C;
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

	.discuss-detail-container {
		max-width: 1200px;
		margin: 0 auto;
		padding: 20px;
		background: $gray-bg;
		min-height: 100vh;

		// 面包屑导航
		.breadcrumb-section {
			margin-bottom: 20px;

			.custom-breadcrumb {
				.item1, .item2, .item3 {
					a {
						color: $gray-text;
						text-decoration: none;
						transition: color 0.3s;

						&:hover {
							color: $primary-color;
						}
					}
				}

				.item3 a {
					color: $primary-color;
					font-weight: 500;
				}
			}
		}

		// 返回按钮
		.back-section {
			margin-bottom: 20px;

			.back-btn {
				display: inline-flex;
				align-items: center;
				gap: 6px;
				background: $white;
				color: $gray-text;
				border: 1px solid $gray-border;
				padding: 8px 16px;
				border-radius: 6px;
				font-size: 14px;
				transition: all 0.3s;

				svg {
					width: 16px;
					height: 16px;
				}

				&:hover {
					color: $primary-color;
					border-color: $primary-color;
				}
			}
		}

		// 主要内容区
		.main-content {
			// 评论卡片
			.discuss-card {
				background: $white;
				border-radius: $border-radius;
				padding: 30px;
				margin-bottom: 30px;
				box-shadow: $shadow;

				.card-header {
					display: flex;
					align-items: center;
					gap: 16px;
					margin-bottom: 24px;
					position: relative;

					.user-avatar {
						width: 64px;
						height: 64px;
						border-radius: 50%;
						overflow: hidden;
						background: linear-gradient(135deg, $primary-light 0%, $primary-color 100%);
						display: flex;
						align-items: center;
						justify-content: center;

						img {
							width: 100%;
							height: 100%;
							object-fit: cover;
						}

						svg {
							width: 32px;
							height: 32px;
							color: $white;
						}
					}

					.user-info {
						flex: 1;

						.username {
							font-size: 20px;
							font-weight: 600;
							color: #333;
							margin: 0 0 4px 0;
						}

						.publish-time {
							font-size: 14px;
							color: $gray-text;
							margin: 0;
						}
					}

					.top-badge {
						display: flex;
						align-items: center;
						gap: 4px;
						padding: 4px 12px;
						background: $warning-color;
						color: $white;
						border-radius: 20px;
						font-size: 12px;
						font-weight: 500;

						svg {
							width: 16px;
							height: 16px;
						}
					}
				}

				.card-content {
					.comment-content {
						font-size: 16px;
						line-height: 1.8;
						color: #333;
						margin-bottom: 20px;

						:deep(.ql-editor) {
							padding: 0;
							font-size: inherit;
						}
					}

					.reply-content {
						background: $gray-light;
						padding: 16px;
						border-radius: 8px;
						border-left: 4px solid $primary-color;

						.reply-title {
							display: flex;
							align-items: center;
							gap: 6px;
							font-size: 14px;
							font-weight: 600;
							color: $primary-color;
							margin: 0 0 8px 0;

							svg {
								width: 16px;
								height: 16px;
							}
						}

						.reply-text {
							font-size: 14px;
							line-height: 1.6;
							color: #555;

							:deep(.ql-editor) {
								padding: 0;
								font-size: inherit;
							}
						}
					}
				}

				.card-footer {
					display: flex;
					align-items: center;
					justify-content: space-between;
					padding-top: 20px;
					border-top: 1px solid $gray-light;

					.stats-info {
						display: flex;
						gap: 24px;

						.stat-item {
							display: flex;
							align-items: center;
							gap: 6px;
							font-size: 14px;

							svg {
								width: 18px;
								height: 18px;
							}

							&:first-child {
								color: $success-color;
							}

							&:last-child {
								color: $danger-color;
							}
						}
					}

					.action-buttons {
						display: flex;
						gap: 12px;

						.el-button {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							padding: 8px 16px;
							font-size: 14px;
							font-weight: 500;
							border-radius: 6px;

							svg {
								width: 16px;
								height: 16px;
							}
						}

						.edit-btn {
							background: $primary-color;
							border-color: $primary-color;
							color: $white;

							&:hover {
								background: $primary-dark;
								border-color: $primary-dark;
							}
						}

						.delete-btn {
							background: $danger-color;
							border-color: $danger-color;
							color: $white;

							&:hover {
								background: #f78989;
								border-color: #f78989;
							}
						}
					}
				}
			}

			// 评论区
			.comment-section {
				.detail-tabs {
					background: $white;
					border-radius: $border-radius;
					overflow: hidden;
					box-shadow: $shadow;

					:deep(.el-tabs__header) {
						margin: 0;
						background: $gray-light;

						.el-tabs__nav-wrap {
							&::after {
								display: none;
							}
						}

						.el-tabs__item {
							padding: 0 24px;
							height: 50px;
							line-height: 50px;
							font-size: 16px;
							font-weight: 500;
							color: $gray-text;
							border: none;

							&:hover {
								color: $primary-color;
							}

							&.is-active {
								color: $primary-color;
								background: $white;
								position: relative;

								&::after {
									content: '';
									position: absolute;
									bottom: 0;
									left: 0;
									right: 0;
									height: 3px;
									background: $primary-color;
								}
							}
						}
					}

					:deep(.el-tabs__content) {
						padding: 30px;
					}

					.comment-form {
						margin-bottom: 30px;
						padding: 20px;
						background: $gray-light;
						border-radius: 8px;

						.form-item {
							margin-bottom: 20px;

							:deep(.el-form-item__label) {
								font-size: 16px;
								font-weight: 600;
								color: #333;
								margin-bottom: 10px;
							}

							.editor {
								:deep(.ql-editor) {
									min-height: 120px;
									font-size: 14px;
								}
							}
						}

						.form-actions {
							text-align: right;

							.el-button {
								display: inline-flex;
								align-items: center;
								gap: 6px;
								padding: 10px 24px;
								font-size: 14px;
								font-weight: 500;

								svg {
									width: 16px;
									height: 16px;
								}
							}

							.submit-btn {
								background: $primary-color;
								border-color: $primary-color;

								&:hover {
									background: $primary-dark;
									border-color: $primary-dark;
								}
							}

							.reset-btn {
								background: $white;
								color: $gray-text;
								border: 1px solid $gray-border;

								&:hover {
									color: $primary-color;
									border-color: $primary-color;
								}
							}
						}
					}

					.comment-list {
						.comment-item {
							position: relative;
							padding: 20px;
							margin-bottom: 20px;
							background: $gray-light;
							border-radius: 8px;
							transition: all 0.3s;

							&:hover {
								box-shadow: 0 2px 8px rgba(0,0,0,0.1);
							}

							.istop {
								position: absolute;
								top: 10px;
								right: 10px;
								background: $warning-color;
								color: $white;
								padding: 4px 8px;
								border-radius: 4px;
								font-size: 12px;

								svg {
									width: 14px;
									height: 14px;
								}
							}

							.comment-user {
								display: flex;
								align-items: center;
								gap: 12px;
								margin-bottom: 12px;

								:deep(.el-image) {
									border-radius: 50%;
								}

								.user-name {
									font-size: 16px;
									font-weight: 600;
									color: #333;
								}
							}

							.comment-content-box {
								margin-bottom: 12px;

								:deep(.ql-editor) {
									padding: 0;
									font-size: 14px;
									line-height: 1.6;
								}

								.comment-meta {
									margin: 8px 0;
									font-size: 12px;
									color: $gray-text;

									.comment-time {
										color: $gray-text;
									}
								}

								.zancai-box {
									display: flex;
									gap: 16px;
									margin: 12px 0;

									.zan-item,
									.cai-item {
										display: flex;
										align-items: center;
										gap: 4px;
										cursor: pointer;
										padding: 4px 8px;
										border-radius: 4px;
										transition: all 0.3s;

										svg {
											width: 16px;
											height: 16px;
										}

										.label {
											font-size: 13px;
										}

										.num {
											font-size: 13px;
											color: $gray-text;
										}

										&:hover {
											background: rgba($primary-color, 0.1);

											svg {
												color: $primary-color;
											}
										}
									}

									.zan-item.active {
										color: $success-color;

										svg {
											color: $success-color;
										}
									}

									.cai-item.active {
										color: $danger-color;

										svg {
											color: $danger-color;
										}
									}
								}

								.comment-actions {
									text-align: right;

									.del-btn {
										padding: 4px 12px;
										font-size: 12px;
										background: $white;
										color: $danger-color;
										border: 1px solid $danger-color;

										&:hover {
											background: $danger-color;
											color: $white;
										}
									}
								}
							}
						}

						.comment-reply {
							margin-top: 12px;
							padding: 12px;
							background: rgba($primary-color, 0.05);
							border-radius: 6px;
							font-size: 14px;

							.reply-label {
								color: $primary-color;
								font-weight: 600;
								margin-right: 8px;
							}
						}
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.discuss-detail-container {
			padding: 10px;

			.main-content {
				.discuss-card {
					padding: 20px;

					.card-header {
						flex-direction: column;
						text-align: center;
						gap: 12px;

						.user-avatar {
							width: 48px;
							height: 48px;

							svg {
								width: 24px;
								height: 24px;
							}
						}

						.top-badge {
							position: absolute;
							top: 0;
							right: 0;
						}
					}

					.card-footer {
						flex-direction: column;
						gap: 16px;

						.action-buttons {
							width: 100%;
							justify-content: center;

							.el-button {
								flex: 1;
							}
						}
					}
				}

				.comment-section {
					.detail-tabs {
						:deep(.el-tabs__content) {
							padding: 20px;
						}
					}
				}
			}
		}
	}
</style>