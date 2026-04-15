const base = {
    get() {
        return {
            url : "http://localhost:8081/PetAdoptionSystem/",
            name: "PetAdoptionSystem",
            // 退出到首页链接
            indexUrl: 'http://localhost:8081/PetAdoptionSystem/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "宠物领养管理系统"
        } 
    }
}
export default base
