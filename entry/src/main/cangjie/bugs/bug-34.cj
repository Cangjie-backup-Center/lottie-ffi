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
class bug34 {

    private var caseName: String = "Test_Lottie_05"
    private var animateName: String = "Test_Lottie_05"
    var controller: LottieController = LottieController()
    @State var animationData: String = ""

    //protected func aboutToAppear():Unit{
    //     this.controller.destroy()
    //}


    func build() {
        Scroll() {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center,
                justifyContent: FlexAlign.Center)) {
                Column {
                            LottieView(config: AnimationConfig(
                                lottieId: this.animateName,
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/本地图片.json",
                                path: "/data/storage/el1/bundle/entry/resources/resfile/data.json",
                                //TODO：所有附件资源都打成zip压缩包，放到entry/resources/新建包下
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/ceshi.zip",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/animation.json",
                                //path: "https://raw.gitcode.com/lipeifsxz/testlottie/blobs/c4e5941d0ca9cb4f38725e9a4a07ca649c74b136/%E6%95%B0%E6%8D%AE.json",
                                //path: "https://raw.gitcode.com/lipeifsxz/testlottie/blobs/b56347d8709062261ca631e77e5b890f1c8f3b51/%E6%95%B0%E6%8D%AE.zip",//可达的网络链接,json含图片资源
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/1_e5e4d937.zip",
                                //path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/banner.json",
                                //path: "/data/storage/el1/bundle/entry/resources/resfile/navidad.json",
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
                }
            }
        }.scrollBar(BarState.Off).width(100.percent)
    }

    protected func aboutToAppear(): Unit {
        //let buffer: Array<UInt8> = loadPath("tupian/data.json", globalAbilityContext)
        //this.animationData = String.fromUtf8(buffer)
        //Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
    }

    protected func aboutToDisappear(): Unit {
        this.controller.destroy()
    }


}
