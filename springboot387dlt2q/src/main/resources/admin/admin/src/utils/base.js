const base = {
    get() {
        return {
            url : "http://localhost:8080/springboot387dlt2q/",
            name: "springboot387dlt2q",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/springboot387dlt2q/front/h5/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "健康管理微信小程序的设计与实现"
        } 
    }
}
export default base
