import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import net.minecraft.core.registries.Registries;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;

/** Exercise the published three-player setup and landlord identity actions. */
public final class LandlordPlayTest extends SanguoshaPlayTest {
    static final String P3="@a[tag=sgs.test.p3,limit=1]";
    ObservedPlayer three;
    public static void main(String[] args) throws Exception {
        registerLoader(new LandlordPlayTest());net.minecraft.gametest.Main.main(args);
    }
    @Override public void load(BiConsumer<ResourceKey<Consumer<GameTestHelper>>,Consumer<GameTestHelper>> sink) {
        sink.accept(ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("sgs_playtest:players")),this::runLandlord);
    }
    String part(int seat){return "@e[type=minecraft:marker,tag=sgs.part,scores={sgs_seat="+seat+"},limit=1]";}
    String playerSelector(int seat){return List.of(P1,P2,P3).get(seat-1);}
    ObservedPlayer playerAt(int seat){return List.of(one,two,three).get(seat-1);}
    void frame(int actor,int target){
        cmd("data modify storage sanguosha:runtime frame set value {actor:"+actor+",source:"+actor+",target:"+target+",skill:\"\",selected:[],targets:[]}");
        cmd("function sanguosha:queue/context with storage sanguosha:runtime frame");
    }
    void call(String fn){cmd("function sanguosha:"+fn+" with storage sanguosha:runtime frame");}
    void runLandlord(GameTestHelper helper) {
        try {
            server=helper.getLevel().getServer();cmd("function cardtable:load");
            one=player(helper,"DDZ_One");two=player(helper,"DDZ_Two");three=player(helper,"DDZ_Three");
            one.addTag("sgs.test.p1");two.addTag("sgs.test.p2");three.addTag("sgs.test.p3");
            cmd("forceload add 0 0");cmd("fill -5 78 -5 5 78 5 minecraft:stone");
            as(P1,"cardtable:admin/create_safe");cmd("scoreboard players set "+C+" ct_game 24");as(C,"cardtable:game/init_selected");
            int table=cmd("scoreboard players get "+C+" ct_id");
            for(int seat=1;seat<=3;seat++) {
                String p=playerSelector(seat);cmd("tag "+p+" add ct.player");cmd("scoreboard players set "+p+" ct_id "+table);cmd("scoreboard players set "+p+" ct_seat "+seat);
            }
            cmd("scoreboard players set "+C+" ct_joined 3");cmd("tag "+P1+" add ct.settings_actor");as(C,"sanguosha:settings/open");
            chooseSetting("斗地主（3人）");eq("setting_enables_three_player_mode",cmd("scoreboard players get "+C+" sgs_mode"),2);
            cmd("tag "+P1+" add ct.start_actor");as(C,"cardtable:game/start");
            check("three_players_start_public_session","score "+C+" ct_state matches 1");
            check("localized_catalog_hero_name_component","data storage sanguosha:catalog heroes[0].name.translate");
            check("localized_catalog_card_label_component","data storage sanguosha:catalog cards[0].label.translate");
            cmd("data modify storage cardtable:i18n value set value \"曹操\"");cmd("function sanguosha:i18n/coerce");
            check("legacy_hero_name_becomes_translation","data storage cardtable:i18n component.translate");
            cmd("data modify storage cardtable:i18n value set value {text:\"玩家自己的名字\"}");cmd("function sanguosha:i18n/coerce");
            check("player_authored_name_is_preserved","data storage cardtable:i18n component{text:\"玩家自己的名字\"}");
            int landlord=0;
            for(int bid:List.of(1,0,3)) {
                int seat=cmd("scoreboard players get "+C+" sgs_need");as(playerSelector(seat),"sanguosha:ui/open");
                eq("bidder_has_three_candidates_"+seat,cmd("data get entity "+part(seat)+" data.sgs.ddz.candidates"),3);
                eq("no_hand_cards_before_bidding_"+seat,cmd("data get entity "+part(seat)+" data.sgs.hand"),0);
                clickCurrent(playerAt(seat),playerSelector(seat),800+bid);if(bid==3)landlord=seat;
            }
            eq("highest_bid_becomes_landlord",cmd("data get entity "+C+" data.sgs.ddz.landlord"),landlord);
            eq("landlord_chooses_first",cmd("scoreboard players get "+C+" sgs_need"),landlord);
            eq("landlord_gets_five_candidates",cmd("data get entity "+part(landlord)+" data.sgs.ddz.candidates"),5);
            for(int i=0;i<3;i++) {
                int seat=cmd("scoreboard players get "+C+" sgs_need");as(playerSelector(seat),"sanguosha:ui/open");
                eq("selection_count_"+seat,cmd("data get entity "+C+" data.sgs.prompt.choices"),seat==landlord?5:3);
                int hero=cmd("data get entity "+C+" data.sgs.prompt.choices[0].id");clickCurrent(playerAt(seat),playerSelector(seat),700+hero);
            }
            for(int seat=1;seat<=3;seat++)eq("four_starting_cards_"+seat,cmd("data get entity "+part(seat)+" data.sgs.hand"),4);
            int baseHp=cmd("data get entity "+part(landlord)+" data.sgs.hero.hp");
            eq("landlord_extra_max_health",cmd("scoreboard players get "+part(landlord)+" sgs_maxhp"),baseHp+1);
            eq("landlord_starts_at_full_health",cmd("scoreboard players get "+part(landlord)+" sgs_hp"),baseHp+1);
            cmd("data modify entity "+C+" data.sgs.queue set value []");cmd("scoreboard players set "+C+" sgs_wait 0");
            cmd("scoreboard players set "+C+" sgs_phase 2");frame(landlord,landlord);call("ddz/bahu");
            eq("bahu_draws_one_before_draw_phase",cmd("data get entity "+part(landlord)+" data.sgs.hand"),5);
            cmd("data modify entity "+part(landlord)+" data.sgs.hand set value []");
            for(int id:List.of(1,2,3))cmd("data modify entity "+part(landlord)+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+id+"}]");
            cmd("data modify entity "+part(landlord)+" data.sgs.judges set value []");
            for(int id:List.of(12,28))cmd("data modify entity "+part(landlord)+" data.sgs.judges append from storage sanguosha:catalog cards[{id:"+id+"}]");
            frame(landlord,landlord);call("ddz/feiyang_offer");
            as(playerSelector(landlord),"sanguosha:inspect/open {table:"+table+",seat:"+landlord+",slot:1}");
            ObservedPlayer lord=playerAt(landlord);int nonce=cmd("scoreboard players get "+playerSelector(landlord)+" sgs_nonce");
            String action=dialogCommand(lord,"trigger sgs_ui set "+(nonce*10000+1501));
            int clear=lord.observedConnection.clearedDialogs;
            command(lord.createCommandSourceStack(),action);as(playerSelector(landlord),"sanguosha:ui/receive");
            check("identity_text_starts_feiyang","data entity "+C+" data.sgs.prompt{prompt_kind:\"ddz_feiyang_judge\"}");
            eq("feiyang_stage_keeps_cursor",lord.observedConnection.clearedDialogs,clear);
            clickCurrent(lord,playerSelector(landlord),500);
            check("judge_selection_keeps_cost_unpaid","data entity "+part(landlord)+" data.sgs.hand[{id:1}]");
            // A stale normal-play selection must not colour a skill cost.
            cmd("scoreboard players set "+playerSelector(landlord)+" sgs_selected 3");
            as(playerSelector(landlord),"sanguosha:ui/open");
            cardColour(lord,103,0xffffff,"stale_single_selection_ignored");
            continuousClick(lord,playerSelector(landlord),101,"feiyang_first_cost");continuousClick(lord,playerSelector(landlord),102,"feiyang_second_cost");
            cardColour(lord,101,0xffff55,"first_material_yellow");
            cardColour(lord,102,0xffff55,"second_material_yellow");
            cardColour(lord,103,0xffffff,"unselected_material_white");
            continuousClick(lord,playerSelector(landlord),101,"remove_material");
            cardColour(lord,101,0xffffff,"deselected_material_white");
            cardColour(lord,102,0xffff55,"remaining_material_yellow");
            continuousClick(lord,playerSelector(landlord),101,"reselect_material");
            clickCurrent(lord,playerSelector(landlord),14);
            eq("feiyang_discards_exactly_two_hand_cards",cmd("data get entity "+part(landlord)+" data.sgs.hand"),1);
            eq("feiyang_discards_one_judge_only",cmd("data get entity "+part(landlord)+" data.sgs.judges"),1);
            check("other_judge_stays","data entity "+part(landlord)+" data.sgs.judges[{id:28}]");
            int farmer=landlord==1?2:1;frame(landlord,farmer);
            cmd("data modify entity "+part(landlord)+" data.sgs.ext set value {}");cmd("scoreboard players set "+part(landlord)+" sgs_hero 0");cmd("data modify entity "+part(landlord)+" data.sgs.equipment set value {}");
            for(int count=0;count<=2;count++) {
                cmd("scoreboard players set "+part(landlord)+" sgs_slash "+count);cmd("scoreboard players set #legal sgs_ctx 1");call("rules/attack");
                eq("landlord_slash_limit_"+count,cmd("scoreboard players get #legal sgs_ctx"),count<2?1:0);
            }
            frame(farmer,landlord);cmd("scoreboard players set "+part(farmer)+" sgs_hp 2");cmd("scoreboard players set "+part(farmer)+" sgs_maxhp 4");call("ddz/gongku");
            as(playerSelector(farmer),"sanguosha:ui/open");clickCurrent(playerAt(farmer),playerSelector(farmer),801);
            eq("gongku_heals_one",cmd("scoreboard players get "+part(farmer)+" sgs_hp"),3);
            int before=cmd("data get entity "+part(farmer)+" data.sgs.hand");frame(farmer,landlord);call("ddz/gongku");as(playerSelector(farmer),"sanguosha:ui/open");clickCurrent(playerAt(farmer),playerSelector(farmer),802);
            eq("gongku_draws_two",cmd("data get entity "+part(farmer)+" data.sgs.hand"),before+2);
            for(int seat=1;seat<=3;seat++)if(seat!=landlord)cmd("scoreboard players set "+part(seat)+" sgs_alive 0");
            cmd("function sanguosha:game/check_win");eq("landlord_wins_after_both_farmers_die",cmd("scoreboard players get "+C+" sgs_win"),1);
            cmd("scoreboard players set "+C+" sgs_state 2");cmd("scoreboard players set "+C+" sgs_win 0");cmd("scoreboard players set "+part(landlord)+" sgs_alive 0");cmd("scoreboard players set "+part(farmer)+" sgs_alive 1");
            cmd("function sanguosha:game/check_win");eq("farmers_win_when_landlord_dies",cmd("scoreboard players get "+C+" sgs_win"),2);
            System.out.println("SGS_PLAY_FINISHED "+passed);helper.succeed();
        }catch(Throwable error){error.printStackTrace();System.out.println("SGS_PLAY_FAILED "+error.getMessage());helper.fail(error.toString());}
    }
}
