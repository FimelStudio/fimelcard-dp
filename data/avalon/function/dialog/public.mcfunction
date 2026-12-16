# 原中文：["出征$(need)人 · 队长："]
$data modify storage avalon:ui dialog.body append value {type:"minecraft:plain_message",width:440,contents:{"translate":"fimel_card.game.16.avalon.dialog.public.text_001","fallback":"出征%1$s人 · 队长：","with":[{"translate":"$(need)","fallback":"$(need)"}],extra:[]}}
data modify storage avalon:ui dialog.body[-1].contents.extra append from storage avalon:names leader
# 原中文：["\n当前队员："]
data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_002","fallback":"\n当前队员："}
data modify storage avalon:ui dialog.body[-1].contents.extra append from storage avalon:names team[]
# 原中文：["\n组队讨论阶段：队长选人后请讨论，再开始投票。"]
execute if score #state av_ctx matches 1 run data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_003","fallback":"\n组队讨论阶段：队长选人后请讨论，再开始投票。"}
# 原中文：["\n组队投票阶段：关闭窗口，Q丢出绿色染料同意、红色染料反对；提交后不能修改。"]
execute if score #state av_ctx matches 2 run data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_004","fallback":"\n组队投票阶段：关闭窗口，%1$s丢出绿色染料同意、红色染料反对；提交后不能修改。","with":[{"keybind":"key.drop"}]}
# 原中文：["\n秘密任务阶段：队员关闭窗口，Q丢出绿色染料成功、红色染料失败；好人只能成功。"]
execute if score #state av_ctx matches 3 run data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_005","fallback":"\n秘密任务阶段：队员关闭窗口，%1$s丢出绿色染料成功、红色染料失败；好人只能成功。","with":[{"keybind":"key.drop"}]}
# 原中文：["\n刺杀阶段：等待刺客选择并确认目标。"]
execute if score #state av_ctx matches 4 run data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_006","fallback":"\n刺杀阶段：等待刺客选择并确认目标。"}
# 原中文：["\n当前刺杀目标："]
execute if score #state av_ctx matches 4 if score #role av_ctx matches 5 run data modify storage avalon:ui dialog.body[-1].contents.extra append value {"translate":"fimel_card.game.16.avalon.dialog.public.text_007","fallback":"\n当前刺杀目标：",color:"red"}
execute if score #state av_ctx matches 4 if score #role av_ctx matches 5 run data modify storage avalon:ui dialog.body[-1].contents.extra append from storage avalon:names target
