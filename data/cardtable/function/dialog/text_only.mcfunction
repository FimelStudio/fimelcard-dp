# 按钮列表为空时改用文字说明窗口，避免 multi_action 的非空校验失败。
$dialog show @s {type:"minecraft:notice",title:$(title),body:$(body),action:$(exit_action),pause:false,can_close_with_escape:true,after_action:"none"}
