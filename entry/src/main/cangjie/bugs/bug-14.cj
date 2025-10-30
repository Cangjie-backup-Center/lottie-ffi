/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry.bugs

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*


internal import lottie.*
internal import ohos_app_cangjie_entry.loadPath
internal import ohos_app_cangjie_entry.globalAbilityContext

internal import ohos.hilog.Hilog

@Entry
@Component
class bug14 {

    private var caseName: String = "Test_Lottie_07"
    private var animateName: String = "Test_Lottie_07"
    var controller: LottieController = LottieController()
    //@State var animationData: String = ""
    //var animationData: String = #"{"v":"5.5.2","fr":60,"ip":0,"op":60,"w":512,"h":512,"ddd":0,"assets":[{"id":"Aa19853e5c3b98a7b8dde147916d26f78","h":114,"w":114,"u":"","p":"https://raw.gitcode.com/openharmony-sig/lottie_turbo/blobs/205ad8b5a8a42e8762fbe4899b8e5e31ce822b8b/startIcon.png","e":1}],"layers":[{"ddd":0,"ty":2,"sr":1,"ks":{"a":{"k":[0,0],"a":0},"p":{"k":[{"t":0,"s":[0,0,0],"i":{"x":[0.75],"y":[0.75]},"o":{"x":[0.25],"y":[0.25]}},{"t":60,"s":[400,400],"i":{"x":[0.75],"y":[0.75]},"o":{"x":[0.25],"y":[0.25]}}],"a":1},"s":{"k":[100,100],"a":0},"r":{"k":0,"a":0},"o":{"k":100,"a":0},"sk":{"k":0,"a":0},"sa":{"k":0,"a":0}},"ao":0,"ip":0,"op":60,"st":0,"bm":0,"ind":0,"refId":"Aa19853e5c3b98a7b8dde147916d26f78"}]}"#

    //protected func aboutToAppear():Unit{
    //     this.controller.destroy()
    //}


    func build() {
        Scroll() {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center,
                justifyContent: FlexAlign.Center)) {

                Row() {
                    Image(@r(app.media.back))
                        .width(20)
                        .height(18)
                        .margin(top: 5, left: 5, right: 10)
                        .onClick({
                            event => Router.back()
                        })
                    Text('PAG').height(25).fontSize(23)
                }.width(90.percent)

                Column {
                            LottieView(config: AnimationConfig(
                                lottieId: this.animateName,
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/本地图片.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/data.json",
                                //path: "https://raw.gitcode.com/lipeifsxz/testlottie/blobs/b56347d8709062261ca631e77e5b890f1c8f3b51/%E6%95%B0%E6%8D%AE.zip",//可达的网络链接,json含图片资源
                                //path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/banner.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/animation.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/navidad.json",
                                path: "/data/storage/el1/bundle/entry/resources/resfile/grunt.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/navidad.json",
                                //path: "https://smarthome-drcn.dbankcdn.com/device/guide/KW38/template/lottie/lottie.zip",
                                //animationData: this.animationData, // animationData优先级 > path 优先级
                                loop: -1,
                                autoplay: false,
                                contentMode: "Contain",
                                useCache: false
                            ), controller: controller)
                        }.width(50.percent).height(160).backgroundColor(Color.GRAY)

                Column() {
                    Button("togglePause").onClick {
                        this.controller.togglePause()
                    }.margin(top:40)
                    Button('destroy')
                        .width(33.percent)
                        .height(35)
                        .shape(ShapeType.Normal)
                        .onClick {
                            =>
                            Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                            Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                            Hilog.error(0, "lipei", "[destroy定位]---------------------[执行 controller.destroy() 函数]------------------")
                            this.controller.destroy()
                        }
                }
            }
        }.scrollBar(BarState.Off).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        //let buffer: Array<UInt8> = loadPath("tupian/data.json", globalAbilityContext)
        //this.animationData = String.fromUtf8(buffer)
        //Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
        Hilog.error(0, "[性能数据]", "[性能数据]-----[牛头]-[begin]-times = ${SystemDateTime.getCurrentTime(isNano: true)}")
    }

    protected func aboutToDisappear(): Unit {
        this.controller.destroy()
    }

}
