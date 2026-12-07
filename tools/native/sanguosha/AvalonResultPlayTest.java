import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import net.minecraft.core.registries.Registries;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.network.chat.contents.TranslatableContents;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;

/** Exercise the production end routes and the packets received by both camps. */
public final class AvalonResultPlayTest extends SanguoshaPlayTest {
    public static void main(String[] args) throws Exception {
        registerLoader(new AvalonResultPlayTest());
        net.minecraft.gametest.Main.main(args);
    }
    @Override public void load(BiConsumer<ResourceKey<Consumer<GameTestHelper>>,Consumer<GameTestHelper>> sink) {
        sink.accept(ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("sgs_playtest:players")),this::results);
    }
    void setup(int role) {
        cmd("kill @e[tag=av.game_entity]");
        for(String p:List.of(P1,P2)) {
            cmd("tag "+p+" add ct.player");cmd("tag "+p+" add av.player");
            cmd("tag "+p+" add av.audience");cmd("tag "+p+" remove av.target");cmd("tag "+p+" remove av.actor");
            cmd("scoreboard players set "+p+" ct_id 101");cmd("scoreboard players set "+p+" av_id 101");
        }
        cmd("tag "+P1+" add av.actor");
        cmd("scoreboard players set "+P1+" av_role 5");cmd("scoreboard players set "+P2+" av_role "+role);
        cmd("scoreboard players set "+P1+" av_seat 1");cmd("scoreboard players set "+P2+" av_seat 2");
        cmd("scoreboard players set "+P1+" av_target 2");
        for(String objective:List.of("ct_id","av_id"))cmd("scoreboard players set "+C+" "+objective+" 101");
        for(String objective:List.of("av_good","av_evil","ct_paused"))cmd("scoreboard players set "+C+" "+objective+" 0");
        for(String objective:List.of("av_round","av_need","av_leader"))cmd("scoreboard players set "+C+" "+objective+" 1");
        cmd("scoreboard players set "+C+" ct_capacity 8");cmd("scoreboard players set "+C+" av_players 2");
        cmd("scoreboard players set "+C+" av_state 4");
        cmd("data merge entity "+C+" {data:{avalon:{results:[]}}}");
        for(ObservedPlayer p:List.of(one,two)) {p.observedConnection.titles.clear();p.observedConnection.subtitleTexts.clear();}
    }
    void expect(String label,String camp,String winner) {
        for(ObservedPlayer p:List.of(one,two)) {
            var c=p.observedConnection;
            eq(label+"_one_title_"+p.getGameProfile().name(),c.titles.size(),1);
            var content=c.titles.get(0).getContents();
            String key=content instanceof TranslatableContents t?t.getKey():"";
            if(!key.equals("fimel_card.game.16.avalon.game."+camp+"_win.text_002"))throw new AssertionError(label+" wrong title "+key);
            eq(label+"_winner_list_"+p.getGameProfile().name(),c.subtitleTexts.get(0).getString().equals(winner)?1:0,1);
        }
        eq(label+"_finished",cmd("scoreboard players get "+C+" av_state"),5);
    }
    void animationChecks() {
        String av="@e[tag=av.reveal,limit=1]";
        cmd("scoreboard players set "+C+" av_timer 96");as(C,"avalon:game/ending_tick");
        check("avalon_poker_flip_15_ticks","data entity "+av+" {item_display:\"on_shelf\",interpolation_duration:15,transformation:{right_rotation:[0f,0f,-1f,0f],translation:[0f,0f,0f],scale:[0.86f,0.86f,0.86f]}}");
        cmd("kill @e[tag=av.game_entity]");
        cmd("scoreboard players set "+C+" sk_id 101");cmd("scoreboard players set "+C+" sk_state 4");
        cmd("scoreboard players set "+C+" ct_capacity 4");
        cmd("data merge entity "+C+" {data:{skull:{seats:{s1:{visible:[{slot:1,model:\"card:skull/set1/back\"}]}}}}}");
        String card="@e[tag=sk.visual,scores={sk_id=101},limit=1]";
        as(C,"skull:visual/refresh");
        check("skull_one_hidden_card","entity "+card);
        check("skull_spread_card_scale","data entity "+card+" {transformation:{scale:[0.68f,0.68f,0.68f]}}");
        cmd("data modify storage flip_test:io uuid set from entity "+card+" UUID");
        as(C,"skull:visual/refresh");
        cmd("execute store success score #uuid_changed sk_ctx run data modify storage flip_test:io uuid set from entity "+card+" UUID");
        eq("skull_refresh_preserves_entity",cmd("scoreboard players get #uuid_changed sk_ctx"),0);
        cmd("data modify entity "+C+" data.skull.seats.s1.visible[0].model set value \"card:skull/set1/flower\"");
        as(C,"skull:visual/refresh");
        check("skull_real_model_starts_face_down","data entity "+card+" {item:{components:{\"minecraft:item_model\":\"card:skull/set1/flower\"}},transformation:{right_rotation:[0f,0f,0f,1f]}}");
        as(C,"skull:visual/refresh");
        eq("skull_refresh_does_not_restart_flip",cmd("scoreboard players get "+card+" sk_timer"),26);
        cmd("summon minecraft:item_display 5 80 0 {Tags:[\"sk.visual\",\"flip.other\"]}");
        cmd("scoreboard players set @e[tag=flip.other,limit=1] sk_id 202");
        cmd("scoreboard players set @e[tag=flip.other,limit=1] sk_timer 2");
        as(C,"skull:visual/tick");
        eq("skull_one_tick_initial_pose",cmd("scoreboard players get "+card+" sk_timer"),25);
        as(C,"skull:visual/tick");
        check("skull_lifts_clear_of_neighbors","data entity "+card+" {interpolation_duration:4,transformation:{translation:[0f,0.14f,0f]}}");
        for(int i=0;i<5;i++)as(C,"skull:visual/tick");
        check("skull_poker_flip_15_ticks","data entity "+card+" {interpolation_duration:15,transformation:{translation:[0f,0.14f,0f],right_rotation:[0f,0f,-1f,0f]}}");
        eq("skull_other_table_not_animated",cmd("scoreboard players get @e[tag=flip.other,limit=1] sk_timer"),2);
        as(C,"skull:visual/refresh");
        cmd("execute store success score #uuid_changed sk_ctx run data modify storage flip_test:io uuid set from entity "+card+" UUID");
        eq("skull_flip_refresh_preserves_entity",cmd("scoreboard players get #uuid_changed sk_ctx"),0);
        for(int i=0;i<16;i++)as(C,"skull:visual/tick");
        check("skull_lands_after_flip","data entity "+card+" {interpolation_duration:3,transformation:{translation:[0f,0f,0f]}}");
        for(int i=0;i<3;i++)as(C,"skull:visual/tick");
        eq("skull_flip_finishes",cmd("scoreboard players get "+card+" sk_timer"),0);
        cmd("scoreboard players set "+card+" sk_timer 26");
        cmd("scoreboard players set "+C+" ct_paused 1");as(C,"skull:tick");
        eq("skull_pause_preserves_pending_flip",cmd("scoreboard players get "+card+" sk_timer"),26);
        cmd("scoreboard players set "+C+" ct_paused 0");
        as(C,"skull:game/finish");
        check("skull_final_card_survives_finish","entity "+card);
        eq("skull_finish_waits_for_animation",cmd("scoreboard players get "+C+" sk_timer"),32);
        for(int tick=0;tick<32;tick++) {
            as(C,"skull:visual/tick");as(C,"skull:round/settle_tick");
        }
        eq("skull_final_cleanup_after_animation",cmd("execute if entity "+card),-999);
        check("skull_final_cleanup_preserves_other_table","entity @e[tag=flip.other]");
    }
    void skullControls() {
        cmd("tag "+C+" add sk.controller");
        for(String p:List.of(P1,P2)) {
            cmd("clear "+p);cmd("tag "+p+" add sk.player");cmd("tag "+p+" add ct.player");
            cmd("scoreboard players set "+p+" sk_id 101");cmd("scoreboard players set "+p+" ct_id 101");
            cmd("scoreboard players set "+p+" sk_pass 0");cmd("scoreboard players set "+p+" sk_alive 1");
            cmd("scoreboard players set "+p+" sk_wins 0");cmd("scoreboard players set "+p+" sk_left 2");
            cmd("scoreboard players set "+p+" sk_count 1");
        }
        cmd("scoreboard players set "+P1+" sk_seat 1");cmd("scoreboard players set "+P2+" sk_seat 2");
        cmd("scoreboard players set "+C+" sk_id 101");cmd("scoreboard players set "+C+" sk_epoch 501");
        cmd("scoreboard players set "+C+" sk_turn 1");cmd("scoreboard players set "+C+" sk_lead 1");
        cmd("scoreboard players set "+C+" sk_state 2");cmd("scoreboard players set "+C+" sk_players 2");
        cmd("scoreboard players set "+C+" sk_bid 0");cmd("scoreboard players set "+C+" sk_total 3");
        String flower="{slot:1,type:0,model:\"card:skull/set1/flower\",name:{text:\"Flower\"}}";
        String skull="{slot:4,type:1,model:\"card:skull/set1/skull\",name:{text:\"Skull\"}}";
        cmd("data modify entity "+C+" data.skull set value {seats:{s1:{owned:["+flower+","+skull+"],hand:["+flower+"],stack:[],visible:[]},s2:{owned:[],hand:[],stack:["+flower+","+flower+"],visible:[]}}}");
        as(C,"skull:player/controls");
        check("skull_bid_turn_has_dye","items entity "+P1+" hotbar.* minecraft:purple_dye");
        eq("skull_off_turn_has_no_dye",cmd("execute if items entity "+P2+" hotbar.* minecraft:purple_dye"),-999);
        int before=one.shown;as(P1,"skull:ui/open");eq("skull_bid_dialog_available",one.shown,before+1);
        cmd("scoreboard players set "+C+" sk_turn 2");as(C,"skull:player/controls");
        eq("skull_previous_turn_dye_recalled",cmd("execute if items entity "+P1+" hotbar.* minecraft:purple_dye"),-999);
        check("skull_next_turn_gets_dye","items entity "+P2+" hotbar.* minecraft:purple_dye");
        cmd("scoreboard players set "+C+" sk_state 4");cmd("scoreboard players set "+C+" sk_flipped 0");
        cmd("scoreboard players set "+C+" sk_bid 3");as(C,"skull:player/controls");
        check("skull_target_head_is_real_player","items entity "+P1+" hotbar.4 minecraft:player_head[minecraft:custom_data~{skull:{head:1b,owner:1,target:2,epoch:501,table:101}}]");
        for(String p:List.of(P1,P2))eq("skull_reveal_dye_recalled_"+p,cmd("execute if items entity "+p+" hotbar.* minecraft:purple_dye"),-999);
        before=one.shown;as(P1,"skull:ui/open");eq("skull_reveal_has_no_dialog",one.shown,before);
        cmd("execute as "+P1+" run function skull:input/head {table:101,owner:1,epoch:500,target:2}");
        eq("skull_stale_head_rejected",cmd("scoreboard players get "+C+" sk_flipped"),0);
        cmd("execute as "+P2+" run function skull:input/head {table:101,owner:1,epoch:501,target:2}");
        eq("skull_foreign_owner_rejected",cmd("scoreboard players get "+C+" sk_flipped"),0);
        cmd("execute as "+P1+" run function skull:input/head {table:202,owner:1,epoch:501,target:2}");
        eq("skull_foreign_table_rejected",cmd("scoreboard players get "+C+" sk_flipped"),0);
        // Drop the actual issued head, keeping its origin/ownership information.
        one.getInventory().setSelectedSlot(4);one.drop(false);as(C,"skull:input/scan");
        eq("skull_q_head_reveals_exactly_one_card",cmd("scoreboard players get "+C+" sk_flipped"),1);
        cmd("execute as "+P1+" run function skull:input/head {table:101,owner:1,epoch:501,target:2}");
        eq("skull_duplicate_old_head_rejected",cmd("scoreboard players get "+C+" sk_flipped"),1);
        cmd("scoreboard players set "+C+" sk_state 5");as(C,"skull:ui/refresh");
        check("skull_discard_includes_already_played_card","items entity "+P1+" hotbar.* minecraft:paper[minecraft:custom_data~{skull:{card:1b,slot:4}}]");
        eq("skull_private_discard_has_no_dialog",one.shown,before);
        cmd("tag "+P1+" add sk.actor");cmd("scoreboard players set #actor_seat sk_ctx 1");
        cmd("data modify storage skull:io action set value {seat:1,slot:4}");as(C,"skull:input/play");
        eq("skull_physical_discard_removes_owned_card",cmd("execute if data entity "+C+" data.skull.seats.s1.owned[{slot:4}]"),-999);
        check("skull_discard_keeps_other_owned_card","data entity "+C+" data.skull.seats.s1.owned[{slot:1}]");
    }
    void results(GameTestHelper helper) {
        try {
            server=helper.getLevel().getServer();cmd("function cardtable:load");
            one=player(helper,"Avalon_Evil");two=player(helper,"Avalon_Good");
            one.addTag("sgs.test.p1");two.addTag("sgs.test.p2");
            cmd("summon minecraft:marker 0 80 0 {Tags:[\"ct.controller\",\"av.controller\"]}");
            setup(1);as(C,"avalon:input/kill");expect("assassinate_merlin","evil","Avalon_Evil");
            setup(2);as(C,"avalon:input/kill");expect("assassinate_percival","good","Avalon_Good");
            setup(3);as(C,"avalon:input/kill");expect("assassinate_loyalist","good","Avalon_Good");
            setup(1);cmd("scoreboard players set "+C+" av_state 3");cmd("scoreboard players set "+C+" av_evil 2");
            cmd("scoreboard players set "+P1+" av_selected 1");cmd("scoreboard players set "+P1+" av_mission 2");
            as(C,"avalon:game/mission_result");expect("three_failed_missions","evil","Avalon_Evil");
            animationChecks();
            skullControls();
            System.out.println("SGS_PLAY_FINISHED "+passed);helper.succeed();
        } catch(Throwable error) {error.printStackTrace();System.out.println("SGS_PLAY_FAILED "+error.getMessage());helper.fail(error.toString());}
    }
}
