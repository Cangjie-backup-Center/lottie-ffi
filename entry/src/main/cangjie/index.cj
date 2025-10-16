package ohos_app_cangjie_entry

internal import ohos.base.LengthProp
internal import ohos.component.Column
internal import ohos.component.Row
internal import ohos.component.Text
internal import ohos.component.CustomView
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView
internal import ohos.component.FontWeight
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State

import ohos.component.Button
import ohos.component.ShapeType
import ohos.router.Router

import lottie.*
import ohos.state_manage.ViewStackProcessor

@Entry
@Component
class EntryView {

    //var controller: LottieController = LottieController()
    //@State var animationData: String = ""
    //var fileName: String = "grunt.json"
    //var fileName: String = "data.json"

    func build() {
        Column(20) {

            //Column {
            //    LottieView(config: AnimationConfig(
            //        //lottieId: "lottie20250823" + this.getUniqueId(),//TODO:lipei----------
            //        /**
            //         * TODO:lipei-----------------------------------------------------
            //         * libpag 用例中 var path = '/data/storage/el1/bundle/entry/resources/resfile/resfile_test2.pag'
            //         */
            //        //path: "/data/storage/el2/base/files/entry/data.json",
            //        //path: "https://assets7.lottiefiles.com/packages/lf20_sF7uci.json",
            //        animationData: this.animationData, // animationData优先级 > path 优先级
            //        loop: 0,
            //        //autoplay: false,
            //        autoplay: true,
            //        contentMode: "Contain"//,
            //        //controller: this.controller
            //    ), controller: controller)
            //}.width(50.percent).height(160).backgroundColor(Color.GRAY)

            Button('API列表')
                .width(90.percent)
                .height(50)
                .shape(ShapeType.Normal)
                .id("ApiList01")
                .onClick {
                    =>
                    // API列表页面api_list.cj
                    Router.push(url: "ApiList")
                }
        }.width(100.percent).height(100.percent).padding(top: 20, left: 10, right: 10)
    }

    //protected func aboutToAppear(): Unit {
    //    let buffer: Array<UInt8> = loadPath(fileName, globalAbilityContext)
    //    this.animationData = String.fromUtf8(buffer)
    //    Hilog.error(0, "lipei", "begin---------------this.animationData.size = ${this.animationData.size}")
    //}

}
