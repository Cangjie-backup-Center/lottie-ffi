package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
internal import ohos.resource_manager.*
internal import ohos.router.*
internal import ohos.prompt_action.PromptAction
internal import ohos.hilog.Hilog
internal import ohos.ability.*

internal import lottie.*

@Entry
@Component
class EntryView {

    func build() {
        Column(20) {
            List() {
                ListItem() {
                    Column(5) {
                        Button('核心功能').width(100.percent).height(35).shape(ShapeType.Normal)
                        //*********************************************************************************
                        //核心功能***************************************************************************

                        Row(5) {
                            Button('API列表')
                                .width(90.percent)
                                .height(50)
                                .shape(ShapeType.Normal)
                                .onClick {
                                    =>
                                    // API列表页面api_list.cj
                                    Router.push(url: "ApiList")
                                }
                                        }

                    }.width(100.percent)
                }
            }.width(100.percent).height(90.percent).scrollBar(BarState.Off)

        }.width(100.percent).height(100.percent).padding(top: 20, left: 10, right: 10)
    }

}
