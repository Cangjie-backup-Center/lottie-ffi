package ohos_app_cangjie_entry

internal import ohos.base.LengthProp
internal import ohos.base.Color
internal import ohos.base.BaseLog
internal import ohos.component.*
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import kit.UIKit.*
import lottie.*
import ohos.component.Button
import ohos.component.ShapeType
import ohos.router.Router
import std.collection.ArrayList
import ohos.hilog.Hilog
import std.math.log

@Entry
@Component
class EntryTestC23 {
    @State
    var message1: String = "test1测试接口"
    var message2: String = "test2测试接口"
    var message3: String = "test3测试接口"
    var message4: String = "test4测试接口"
    var message5: String = "test5测试接口"
    var message6: String = "test6测试接口"
    var message7: String = "test7测试接口"
    var message8: String = "test8测试接口"
    var message9: String = "test9测试接口"
    var message10: String = "test10测试接口"
    var message11: String = "test11测试接口"
    var message12: String = "test12测试接口"
    var message13: String = "test13测试接口"
    var message14: String = "test14测试接口"
    var message15: String = "test15测试接口"
    let scroller = Scroller()
    func build() {
        Column() {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Start)) {
                Row() {
                    Button("1 测试接口")
                        .id("test3_index_1")
                        .onClick {
                            => test3_1()
                        }
                    Button("2 测试接口")
                        .id("test3_index_2")
                        .onClick {
                            => test3_2()
                        }
                }
                Button("首页")
                    .id("anchorshouye23")
                    .onClick({
                        evt => Router.back()
                    })
            }.margin(right: 15)
        }
    }
}

func test3_1() {
    let sc1 = ContentFIllMode.Fill
    let sc2 = ContentFIllMode.Top
    let sc3 = ContentFIllMode.Cover
    let sc4 = ContentFIllMode.Bottom
    let sc5 = ContentFIllMode.Contain
    if (sc1 == ContentFIllMode.Fill) {
    	Hilog.error(0, "**cwl**", "--填充模式--Fill----")
    }
    if (sc2 == ContentFIllMode.Top) {
    	Hilog.error(0, "**cwl**", "--填充模式--Top----")
    }
    if (sc3 == ContentFIllMode.Cover) {
    	Hilog.error(0, "**cwl**", "--填充模式--Cover----")
    }
    if (sc4 == ContentFIllMode.Bottom){
    	Hilog.error(0, "**cwl**", "--填充模式--Bottom----")
    }
    if (sc5 == ContentFIllMode.Contain) {
    	Hilog.error(0, "**cwl**", "--填充模式--Contain----")
    }
    var scc = LottieController()
    let spp = scc.segments
    let spp1 = scc.currentRawFrame

}
func test3_2() {
    unsafe {
        var sc = ImageAssetDelegate(LibC.mallocCString("123"),LibC.mallocCString("456"))
    }
    var sc1 = AnimationSegment(1.03,1.05)
    let arr: VArray<Float64, $2> = VArray<Float64, $2>({ i => Float64(i) })
    unsafe {
    var sc2 = LottieDataConfig(lottieId: LibC.mallocCString("456"),
        loop: 1,
        autoplay: false,
        autoSkip: false,
        path: LibC.mallocCString("123"),
        animationData: LibC.mallocCString("123"),
        initialSegment: arr,
        contentMode: LibC.mallocCString("123"),
        frameRate: 2,
        listener: LottieListenerConfig(LottieListener()),
        density: 1.0,
        controller: 1,
        setImageAssetDelegate: unsafe {zeroValue<CPointer<ImageAssetDelegate>>()},
        setImageAssetDelegateSize: 1,
        useCache: true,animator: 1)
        }
    var sc3 = LottieListenerConfig(LottieListener())
    var sc4 = LottieListener()
//    var sc5 = LottieListener2()
//    let sp1: CPointer<AnimationSegment> =unsafe {zeroValue<CPointer<AnimationSegment>>()}
//    unsafe {free_CPointer_AnimationSegment(sp1)}

    let s999 = LottieListenerConfig()
}
