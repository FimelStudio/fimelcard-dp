# 仅在按钮非空时调用；与空列表分支隔离，避免宏预解析提前失败。
$dialog show @s {type:"minecraft:multi_action",title:$(title),body:$(body),columns:$(columns),actions:$(actions),exit_action:$(exit_action),pause:false,can_close_with_escape:true,after_action:"none"}
