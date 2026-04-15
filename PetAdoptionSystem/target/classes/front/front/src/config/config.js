export default {
	baseUrl: 'http://localhost:8081/PetAdoptionSystem/',
	name: '/PetAdoptionSystem',
	indexNav: [
		{
			name: '宠物信息',
			url: '/index/chongwuxinxi',
		},
		{
			name: '领养交流区',
			url: '/index/forum'
		}, 
		{
			name: '公告',
			url: '/index/news'
		},
	],
	cateList: [
		{
			name: '领养交流区',
			refTable: 'forumtype',
			refColumn: 'typename',
		},
		{
			name: '公告',
			refTable: 'newstype',
			refColumn: 'typename',
		},
	]
}
