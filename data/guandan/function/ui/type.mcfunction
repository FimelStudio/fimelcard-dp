# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["梅花2"]
execute if score #ui_type gd_ctx matches 0 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_001","slices":["퀀","퀁","퀂","퀃","퀄","퀅"],"selected_slices":["텄","텅","텆","텇","텈","텉"],"wild_slices":["튈","튉","튊","튋","튌","튍"],"selected_wild_slices":["폌","폍","폎","폏","폐","폑"]}
# 原中文：["梅花3"]
execute if score #ui_type gd_ctx matches 1 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_002","slices":["퀆","퀇","퀈","퀉","퀊","퀋"],"selected_slices":["텊","텋","테","텍","텎","텏"],"wild_slices":["튎","튏","튐","튑","튒","튓"],"selected_wild_slices":["폒","폓","폔","폕","폖","폗"]}
# 原中文：["梅花4"]
execute if score #ui_type gd_ctx matches 2 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_003","slices":["퀌","퀍","퀎","퀏","퀐","퀑"],"selected_slices":["텐","텑","텒","텓","텔","텕"],"wild_slices":["튔","튕","튖","튗","튘","튙"],"selected_wild_slices":["폘","폙","폚","폛","폜","폝"]}
# 原中文：["梅花5"]
execute if score #ui_type gd_ctx matches 3 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_004","slices":["퀒","퀓","퀔","퀕","퀖","퀗"],"selected_slices":["텖","텗","텘","텙","텚","텛"],"wild_slices":["튚","튛","튜","튝","튞","튟"],"selected_wild_slices":["폞","폟","폠","폡","폢","폣"]}
# 原中文：["梅花6"]
execute if score #ui_type gd_ctx matches 4 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_005","slices":["퀘","퀙","퀚","퀛","퀜","퀝"],"selected_slices":["템","텝","텞","텟","텠","텡"],"wild_slices":["튠","튡","튢","튣","튤","튥"],"selected_wild_slices":["폤","폥","폦","폧","폨","폩"]}
# 原中文：["梅花7"]
execute if score #ui_type gd_ctx matches 5 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_006","slices":["퀞","퀟","퀠","퀡","퀢","퀣"],"selected_slices":["텢","텣","텤","텥","텦","텧"],"wild_slices":["튦","튧","튨","튩","튪","튫"],"selected_wild_slices":["폪","폫","포","폭","폮","폯"]}
# 原中文：["梅花8"]
execute if score #ui_type gd_ctx matches 6 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_007","slices":["퀤","퀥","퀦","퀧","퀨","퀩"],"selected_slices":["텨","텩","텪","텫","텬","텭"],"wild_slices":["튬","튭","튮","튯","튰","튱"],"selected_wild_slices":["폰","폱","폲","폳","폴","폵"]}
# 原中文：["梅花9"]
execute if score #ui_type gd_ctx matches 7 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_008","slices":["퀪","퀫","퀬","퀭","퀮","퀯"],"selected_slices":["텮","텯","텰","텱","텲","텳"],"wild_slices":["튲","튳","튴","튵","튶","튷"],"selected_wild_slices":["폶","폷","폸","폹","폺","폻"]}
# 原中文：["梅花10"]
execute if score #ui_type gd_ctx matches 8 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_009","slices":["퀰","퀱","퀲","퀳","퀴","퀵"],"selected_slices":["텴","텵","텶","텷","텸","텹"],"wild_slices":["트","특","튺","튻","튼","튽"],"selected_wild_slices":["폼","폽","폾","폿","퐀","퐁"]}
# 原中文：["梅花J"]
execute if score #ui_type gd_ctx matches 9 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_010","slices":["퀶","퀷","퀸","퀹","퀺","퀻"],"selected_slices":["텺","텻","텼","텽","텾","텿"],"wild_slices":["튾","튿","틀","틁","틂","틃"],"selected_wild_slices":["퐂","퐃","퐄","퐅","퐆","퐇"]}
# 原中文：["梅花Q"]
execute if score #ui_type gd_ctx matches 10 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_011","slices":["퀼","퀽","퀾","퀿","큀","큁"],"selected_slices":["톀","톁","톂","톃","톄","톅"],"wild_slices":["틄","틅","틆","틇","틈","틉"],"selected_wild_slices":["퐈","퐉","퐊","퐋","퐌","퐍"]}
# 原中文：["梅花K"]
execute if score #ui_type gd_ctx matches 11 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_012","slices":["큂","큃","큄","큅","큆","큇"],"selected_slices":["톆","톇","톈","톉","톊","톋"],"wild_slices":["틊","틋","틌","틍","틎","틏"],"selected_wild_slices":["퐎","퐏","퐐","퐑","퐒","퐓"]}
# 原中文：["梅花A"]
execute if score #ui_type gd_ctx matches 12 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_013","slices":["큈","큉","큊","큋","큌","큍"],"selected_slices":["톌","톍","톎","톏","톐","톑"],"wild_slices":["틐","틑","틒","틓","틔","틕"],"selected_wild_slices":["퐔","퐕","퐖","퐗","퐘","퐙"]}
# 原中文：["方块2"]
execute if score #ui_type gd_ctx matches 13 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_014","slices":["큎","큏","큐","큑","큒","큓"],"selected_slices":["톒","톓","톔","톕","톖","톗"],"wild_slices":["틖","틗","틘","틙","틚","틛"],"selected_wild_slices":["퐚","퐛","퐜","퐝","퐞","퐟"]}
# 原中文：["方块3"]
execute if score #ui_type gd_ctx matches 14 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_015","slices":["큔","큕","큖","큗","큘","큙"],"selected_slices":["톘","톙","톚","톛","톜","톝"],"wild_slices":["틜","틝","틞","틟","틠","틡"],"selected_wild_slices":["퐠","퐡","퐢","퐣","퐤","퐥"]}
# 原中文：["方块4"]
execute if score #ui_type gd_ctx matches 15 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_016","slices":["큚","큛","큜","큝","큞","큟"],"selected_slices":["톞","톟","토","톡","톢","톣"],"wild_slices":["틢","틣","틤","틥","틦","틧"],"selected_wild_slices":["퐦","퐧","퐨","퐩","퐪","퐫"]}
# 原中文：["方块5"]
execute if score #ui_type gd_ctx matches 16 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_017","slices":["큠","큡","큢","큣","큤","큥"],"selected_slices":["톤","톥","톦","톧","톨","톩"],"wild_slices":["틨","틩","틪","틫","틬","틭"],"selected_wild_slices":["퐬","퐭","퐮","퐯","퐰","퐱"]}
# 原中文：["方块6"]
execute if score #ui_type gd_ctx matches 17 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_018","slices":["큦","큧","큨","큩","큪","큫"],"selected_slices":["톪","톫","톬","톭","톮","톯"],"wild_slices":["틮","틯","티","틱","틲","틳"],"selected_wild_slices":["퐲","퐳","퐴","퐵","퐶","퐷"]}
# 原中文：["方块7"]
execute if score #ui_type gd_ctx matches 18 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_019","slices":["크","큭","큮","큯","큰","큱"],"selected_slices":["톰","톱","톲","톳","톴","통"],"wild_slices":["틴","틵","틶","틷","틸","틹"],"selected_wild_slices":["퐸","퐹","퐺","퐻","퐼","퐽"]}
# 原中文：["方块8"]
execute if score #ui_type gd_ctx matches 19 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_020","slices":["큲","큳","클","큵","큶","큷"],"selected_slices":["톶","톷","톸","톹","톺","톻"],"wild_slices":["틺","틻","틼","틽","틾","틿"],"selected_wild_slices":["퐾","퐿","푀","푁","푂","푃"]}
# 原中文：["方块9"]
execute if score #ui_type gd_ctx matches 20 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_021","slices":["큸","큹","큺","큻","큼","큽"],"selected_slices":["톼","톽","톾","톿","퇀","퇁"],"wild_slices":["팀","팁","팂","팃","팄","팅"],"selected_wild_slices":["푄","푅","푆","푇","푈","푉"]}
# 原中文：["方块10"]
execute if score #ui_type gd_ctx matches 21 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_022","slices":["큾","큿","킀","킁","킂","킃"],"selected_slices":["퇂","퇃","퇄","퇅","퇆","퇇"],"wild_slices":["팆","팇","팈","팉","팊","팋"],"selected_wild_slices":["푊","푋","푌","푍","푎","푏"]}
# 原中文：["方块J"]
execute if score #ui_type gd_ctx matches 22 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_023","slices":["킄","킅","킆","킇","킈","킉"],"selected_slices":["퇈","퇉","퇊","퇋","퇌","퇍"],"wild_slices":["파","팍","팎","팏","판","팑"],"selected_wild_slices":["푐","푑","푒","푓","푔","푕"]}
# 原中文：["方块Q"]
execute if score #ui_type gd_ctx matches 23 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_024","slices":["킊","킋","킌","킍","킎","킏"],"selected_slices":["퇎","퇏","퇐","퇑","퇒","퇓"],"wild_slices":["팒","팓","팔","팕","팖","팗"],"selected_wild_slices":["푖","푗","푘","푙","푚","푛"]}
# 原中文：["方块K"]
execute if score #ui_type gd_ctx matches 24 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_025","slices":["킐","킑","킒","킓","킔","킕"],"selected_slices":["퇔","퇕","퇖","퇗","퇘","퇙"],"wild_slices":["팘","팙","팚","팛","팜","팝"],"selected_wild_slices":["표","푝","푞","푟","푠","푡"]}
# 原中文：["方块A"]
execute if score #ui_type gd_ctx matches 25 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_026","slices":["킖","킗","킘","킙","킚","킛"],"selected_slices":["퇚","퇛","퇜","퇝","퇞","퇟"],"wild_slices":["팞","팟","팠","팡","팢","팣"],"selected_wild_slices":["푢","푣","푤","푥","푦","푧"]}
# 原中文：["红桃2"]
execute if score #ui_type gd_ctx matches 26 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_027","slices":["킜","킝","킞","킟","킠","킡"],"selected_slices":["퇠","퇡","퇢","퇣","퇤","퇥"],"wild_slices":["팤","팥","팦","팧","패","팩"],"selected_wild_slices":["푨","푩","푪","푫","푬","푭"]}
# 原中文：["红桃3"]
execute if score #ui_type gd_ctx matches 27 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_028","slices":["킢","킣","키","킥","킦","킧"],"selected_slices":["퇦","퇧","퇨","퇩","퇪","퇫"],"wild_slices":["팪","팫","팬","팭","팮","팯"],"selected_wild_slices":["푮","푯","푰","푱","푲","푳"]}
# 原中文：["红桃4"]
execute if score #ui_type gd_ctx matches 28 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_029","slices":["킨","킩","킪","킫","킬","킭"],"selected_slices":["퇬","퇭","퇮","퇯","퇰","퇱"],"wild_slices":["팰","팱","팲","팳","팴","팵"],"selected_wild_slices":["푴","푵","푶","푷","푸","푹"]}
# 原中文：["红桃5"]
execute if score #ui_type gd_ctx matches 29 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_030","slices":["킮","킯","킰","킱","킲","킳"],"selected_slices":["퇲","퇳","퇴","퇵","퇶","퇷"],"wild_slices":["팶","팷","팸","팹","팺","팻"],"selected_wild_slices":["푺","푻","푼","푽","푾","푿"]}
# 原中文：["红桃6"]
execute if score #ui_type gd_ctx matches 30 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_031","slices":["킴","킵","킶","킷","킸","킹"],"selected_slices":["퇸","퇹","퇺","퇻","퇼","퇽"],"wild_slices":["팼","팽","팾","팿","퍀","퍁"],"selected_wild_slices":["풀","풁","풂","풃","풄","풅"]}
# 原中文：["红桃7"]
execute if score #ui_type gd_ctx matches 31 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_032","slices":["킺","킻","킼","킽","킾","킿"],"selected_slices":["퇾","퇿","툀","툁","툂","툃"],"wild_slices":["퍂","퍃","퍄","퍅","퍆","퍇"],"selected_wild_slices":["풆","풇","품","풉","풊","풋"]}
# 原中文：["红桃8"]
execute if score #ui_type gd_ctx matches 32 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_033","slices":["타","탁","탂","탃","탄","탅"],"selected_slices":["툄","툅","툆","툇","툈","툉"],"wild_slices":["퍈","퍉","퍊","퍋","퍌","퍍"],"selected_wild_slices":["풌","풍","풎","풏","풐","풑"]}
# 原中文：["红桃9"]
execute if score #ui_type gd_ctx matches 33 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_034","slices":["탆","탇","탈","탉","탊","탋"],"selected_slices":["툊","툋","툌","툍","툎","툏"],"wild_slices":["퍎","퍏","퍐","퍑","퍒","퍓"],"selected_wild_slices":["풒","풓","풔","풕","풖","풗"]}
# 原中文：["红桃10"]
execute if score #ui_type gd_ctx matches 34 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_035","slices":["탌","탍","탎","탏","탐","탑"],"selected_slices":["툐","툑","툒","툓","툔","툕"],"wild_slices":["퍔","퍕","퍖","퍗","퍘","퍙"],"selected_wild_slices":["풘","풙","풚","풛","풜","풝"]}
# 原中文：["红桃J"]
execute if score #ui_type gd_ctx matches 35 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_036","slices":["탒","탓","탔","탕","탖","탗"],"selected_slices":["툖","툗","툘","툙","툚","툛"],"wild_slices":["퍚","퍛","퍜","퍝","퍞","퍟"],"selected_wild_slices":["풞","풟","풠","풡","풢","풣"]}
# 原中文：["红桃Q"]
execute if score #ui_type gd_ctx matches 36 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_037","slices":["탘","탙","탚","탛","태","택"],"selected_slices":["툜","툝","툞","툟","툠","툡"],"wild_slices":["퍠","퍡","퍢","퍣","퍤","퍥"],"selected_wild_slices":["풤","풥","풦","풧","풨","풩"]}
# 原中文：["红桃K"]
execute if score #ui_type gd_ctx matches 37 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_038","slices":["탞","탟","탠","탡","탢","탣"],"selected_slices":["툢","툣","툤","툥","툦","툧"],"wild_slices":["퍦","퍧","퍨","퍩","퍪","퍫"],"selected_wild_slices":["풪","풫","풬","풭","풮","풯"]}
# 原中文：["红桃A"]
execute if score #ui_type gd_ctx matches 38 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_039","slices":["탤","탥","탦","탧","탨","탩"],"selected_slices":["툨","툩","툪","툫","투","툭"],"wild_slices":["퍬","퍭","퍮","퍯","퍰","퍱"],"selected_wild_slices":["풰","풱","풲","풳","풴","풵"]}
# 原中文：["黑桃2"]
execute if score #ui_type gd_ctx matches 39 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_040","slices":["탪","탫","탬","탭","탮","탯"],"selected_slices":["툮","툯","툰","툱","툲","툳"],"wild_slices":["퍲","퍳","퍴","퍵","퍶","퍷"],"selected_wild_slices":["풶","풷","풸","풹","풺","풻"]}
# 原中文：["黑桃3"]
execute if score #ui_type gd_ctx matches 40 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_041","slices":["탰","탱","탲","탳","탴","탵"],"selected_slices":["툴","툵","툶","툷","툸","툹"],"wild_slices":["퍸","퍹","퍺","퍻","퍼","퍽"],"selected_wild_slices":["풼","풽","풾","풿","퓀","퓁"]}
# 原中文：["黑桃4"]
execute if score #ui_type gd_ctx matches 41 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_042","slices":["탶","탷","탸","탹","탺","탻"],"selected_slices":["툺","툻","툼","툽","툾","툿"],"wild_slices":["퍾","퍿","펀","펁","펂","펃"],"selected_wild_slices":["퓂","퓃","퓄","퓅","퓆","퓇"]}
# 原中文：["黑桃5"]
execute if score #ui_type gd_ctx matches 42 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_043","slices":["탼","탽","탾","탿","턀","턁"],"selected_slices":["퉀","퉁","퉂","퉃","퉄","퉅"],"wild_slices":["펄","펅","펆","펇","펈","펉"],"selected_wild_slices":["퓈","퓉","퓊","퓋","퓌","퓍"]}
# 原中文：["黑桃6"]
execute if score #ui_type gd_ctx matches 43 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_044","slices":["턂","턃","턄","턅","턆","턇"],"selected_slices":["퉆","퉇","퉈","퉉","퉊","퉋"],"wild_slices":["펊","펋","펌","펍","펎","펏"],"selected_wild_slices":["퓎","퓏","퓐","퓑","퓒","퓓"]}
# 原中文：["黑桃7"]
execute if score #ui_type gd_ctx matches 44 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_045","slices":["턈","턉","턊","턋","턌","턍"],"selected_slices":["퉌","퉍","퉎","퉏","퉐","퉑"],"wild_slices":["펐","펑","펒","펓","펔","펕"],"selected_wild_slices":["퓔","퓕","퓖","퓗","퓘","퓙"]}
# 原中文：["黑桃8"]
execute if score #ui_type gd_ctx matches 45 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_046","slices":["턎","턏","턐","턑","턒","턓"],"selected_slices":["퉒","퉓","퉔","퉕","퉖","퉗"],"wild_slices":["펖","펗","페","펙","펚","펛"],"selected_wild_slices":["퓚","퓛","퓜","퓝","퓞","퓟"]}
# 原中文：["黑桃9"]
execute if score #ui_type gd_ctx matches 46 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_047","slices":["턔","턕","턖","턗","턘","턙"],"selected_slices":["퉘","퉙","퉚","퉛","퉜","퉝"],"wild_slices":["펜","펝","펞","펟","펠","펡"],"selected_wild_slices":["퓠","퓡","퓢","퓣","퓤","퓥"]}
# 原中文：["黑桃10"]
execute if score #ui_type gd_ctx matches 47 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_048","slices":["턚","턛","턜","턝","턞","턟"],"selected_slices":["퉞","퉟","퉠","퉡","퉢","퉣"],"wild_slices":["펢","펣","펤","펥","펦","펧"],"selected_wild_slices":["퓦","퓧","퓨","퓩","퓪","퓫"]}
# 原中文：["黑桃J"]
execute if score #ui_type gd_ctx matches 48 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_049","slices":["턠","턡","턢","턣","턤","턥"],"selected_slices":["퉤","퉥","퉦","퉧","퉨","퉩"],"wild_slices":["펨","펩","펪","펫","펬","펭"],"selected_wild_slices":["퓬","퓭","퓮","퓯","퓰","퓱"]}
# 原中文：["黑桃Q"]
execute if score #ui_type gd_ctx matches 49 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_050","slices":["턦","턧","턨","턩","턪","턫"],"selected_slices":["퉪","퉫","퉬","퉭","퉮","퉯"],"wild_slices":["펮","펯","펰","펱","펲","펳"],"selected_wild_slices":["퓲","퓳","퓴","퓵","퓶","퓷"]}
# 原中文：["黑桃K"]
execute if score #ui_type gd_ctx matches 50 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_051","slices":["턬","턭","턮","턯","터","턱"],"selected_slices":["퉰","퉱","퉲","퉳","퉴","퉵"],"wild_slices":["펴","펵","펶","펷","편","펹"],"selected_wild_slices":["퓸","퓹","퓺","퓻","퓼","퓽"]}
# 原中文：["黑桃A"]
execute if score #ui_type gd_ctx matches 51 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_052","slices":["턲","턳","턴","턵","턶","턷"],"selected_slices":["퉶","퉷","퉸","퉹","퉺","퉻"],"wild_slices":["펺","펻","펼","펽","펾","펿"],"selected_wild_slices":["퓾","퓿","픀","픁","픂","픃"]}
# 原中文：["小王"]
execute if score #ui_type gd_ctx matches 52 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_053","slices":["털","턹","턺","턻","턼","턽"],"selected_slices":["퉼","퉽","퉾","퉿","튀","튁"],"wild_slices":["폀","폁","폂","폃","폄","폅"],"selected_wild_slices":["프","픅","픆","픇","픈","픉"]}
# 原中文：["大王"]
execute if score #ui_type gd_ctx matches 53 run data merge storage guandan:ui {"card_name":"fimel_card.game.18.guandan.ui.type.card_name_054","slices":["턾","턿","텀","텁","텂","텃"],"selected_slices":["튂","튃","튄","튅","튆","튇"],"wild_slices":["폆","폇","폈","평","폊","폋"],"selected_wild_slices":["픊","픋","플","픍","픎","픏"]}
