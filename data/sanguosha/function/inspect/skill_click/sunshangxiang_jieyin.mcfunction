$data modify storage sanguosha:ui dialog.body[-1].contents.extra[16].click_event set value {"action":"run_command","command":"trigger sgs_ui set $(command)"}
data modify storage sanguosha:ui dialog.body[-1].contents.extra[16].hover_event set value {"action":"show_text","value":{"text":"点击发动；时机和费用在提交时复验。","color":"yellow"}}
$data modify storage sanguosha:ui dialog.body[-1].contents.extra[20].click_event set value {"action":"run_command","command":"trigger sgs_ui set $(command)"}
data modify storage sanguosha:ui dialog.body[-1].contents.extra[20].hover_event set value {"action":"show_text","value":{"text":"点击发动；时机和费用在提交时复验。","color":"yellow"}}
