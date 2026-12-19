import java.util.List;
import net.minecraft.commands.arguments.EntityAnchorArgument.Anchor;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.server.dialog.MultiActionDialog;
import net.minecraft.world.level.GameType;

/** Exercise the actual Q items and the buttons delivered to both players. */
public final class CatanPlayTest extends SanguoshaPlayTest {
    public static void main(String[] args) throws Exception {
        registerLoader(new CatanPlayTest());
        net.minecraft.gametest.Main.main(args);
    }

    void q(ObservedPlayer player, int slot) {
        player.getInventory().setSelectedSlot(slot);
        player.drop(false);
        cmd("function catan:tick");
    }

    void settle() {
        for(int i=0;i<180;i++) {
            if(cmd("scoreboard players get "+C+" ca_anim")<=0 &&
               cmd("scoreboard players get "+C+" ca_vtimer")<=0 &&
               cmd("scoreboard players get "+C+" ca_state")!=10) return;
            cmd("function catan:tick");
        }
        throw new AssertionError("Board did not finish resolving the action");
    }
    void place(ObservedPlayer player,int slot,double x,double z,String path,int owner) {
        String selector=player==one?P1:P2;
        cmd("execute at "+C+" run tp "+selector+" ~"+x+" ~2 ~"+z+" 0 90");
        q(player,slot);
        eq("preview_"+path,cmd("data get entity "+C+" data.catan."+path),0);
        q(player,slot);settle();
        eq("placed_"+path,cmd("data get entity "+C+" data.catan."+path),owner);
    }
    void opening() {
        // Four-seat board. Each player places a settlement and an adjoining road twice.
        place(one,0,-.433013,-1,"vertex_owner[0]",1);
        place(one,1,-.541266,-.9375,"road_owner[0]",1);
        place(two,0,-.866025,-.5,"vertex_owner[11]",2);
        place(two,1,-.757772,-.5625,"road_owner[10]",2);
        place(two,0,-1.082532,.125,"vertex_owner[27]",2);
        place(two,1,-1.082532,0,"road_owner[33]",2);
        place(one,0,0,1,"vertex_owner[52]",1);
        place(one,1,-.108253,.9375,"road_owner[68]",1);
        eq("ready_to_roll",cmd("scoreboard players get "+C+" ca_state"),3);
        int before=one.shown;
        q(one,5);
        eq("no_offer_before_roll",one.shown,before);
        check("pre_roll_hint","data storage catan:hud incoming{translate:\"fimel_card.game.21.catan.direct.roll_first.text_001\"}");
        q(one,7);settle();
        if(cmd("scoreboard players get "+C+" ca_state")==6) {
            cmd("execute at "+C+" run tp "+P1+" ~ ~2 ~ 0 90");
            q(one,7);q(one,7);settle();
        }
        eq("after_roll",cmd("scoreboard players get "+C+" ca_state"),4);
        cmd("tp "+P1+" 0 79 -3");cmd("tp "+P2+" 0 79 3");
    }

    void button(ObservedPlayer player, int code) {
        var dialog=(MultiActionDialog)player.lastDialog;
        for (var button:dialog.actions()) {
            var event=button.action().orElseThrow().createAction(java.util.Map.of()).orElseThrow();
            if (event instanceof ClickEvent.RunCommand run && run.command().endsWith(String.format("%04d",code))) {
                command(player.createCommandSourceStack(),run.command());
                cmd("function catan:tick");
                return;
            }
        }
        throw new AssertionError("Missing trade button "+code);
    }

    void finishGame() {
        // Fast-forward to an eight-point position on the same board. The upgrade
        // and final development card must go through the regular hotbar actions.
        cmd("data modify entity "+C+" data.catan merge value {phase:4,dev_deck:[4],bank:[18,18,18,16,15],p2:{resources:[1,0,1,3,4],knights:3,dev:[0,0,0,0,4]}}");
        as(C,"catan:engine/context");as(C,"catan:engine/commit");as(C,"catan:game/sync");
        cmd("function catan:tick");
        eq("late_game_points",cmd("data get entity "+C+" data.catan.p2.vp"),8);
        cmd("execute at "+C+" run tp "+P2+" ~-0.866025 ~2 ~-0.5 0 90");
        q(two,2);q(two,2);settle();
        eq("city_built",cmd("data get entity "+C+" data.catan.vertex_level[11]"),2);
        eq("after_city_points",cmd("data get entity "+C+" data.catan.p2.vp"),9);
        q(two,3);
        eq("bought_victory_point",cmd("data get entity "+C+" data.catan.p2.vp"),10);
        eq("winner",cmd("scoreboard players get "+C+" ca_winner"),2);
        for(int i=0;i<101 && cmd("scoreboard players get "+C+" ct_state")==1;i++) cmd("function catan:tick");
        eq("back_to_lobby",cmd("scoreboard players get "+C+" ct_state"),0);
        for(String p:List.of(P1,P2))
            check("tools_removed","entity "+p+" unless data entity "+p+" Inventory[{components:{\"minecraft:custom_data\":{catan:{tool:1b}}}}]");
    }

    @Override void run(GameTestHelper helper) {
        try {
            server=helper.getLevel().getServer();
            cmd("function cardtable:load");
            one=player(helper,"Catan_One");two=player(helper,"Catan_Two");
            one.addTag("sgs.test.p1");two.addTag("sgs.test.p2");
            one.setGameMode(GameType.ADVENTURE);two.setGameMode(GameType.ADVENTURE);
            cmd("forceload add 0 0");cmd("fill -5 78 -5 5 78 5 minecraft:stone");
            cmd("tp "+P1+" 0 79 -3");cmd("tp "+P2+" 0 79 3");
            as(P1,"cardtable:admin/create_safe");
            cmd("scoreboard players set "+C+" ct_game 21");as(C,"cardtable:game/init_selected");
            cmd("scoreboard players set "+C+" ca_first 1");
            cmd("scoreboard players set "+C+" ct_joined 2");
            for(String p:List.of(P1,P2)) {
                cmd("tag "+p+" add ct.player");
                cmd("scoreboard players operation "+p+" ct_id = "+C+" ct_id");
            }
            cmd("scoreboard players set "+P1+" ct_seat 1");cmd("scoreboard players set "+P2+" ct_seat 3");
            as(C,"catan:game/start");
            cmd("scoreboard players set "+C+" ct_state 1");
            cmd("function catan:tick");opening();
            // Standardise the inventory after the random roll, leaving the board and turn intact.
            cmd("data modify entity "+C+" data.catan merge value {bank:[18,18,19,19,19],p1:{resources:[1,0,0,0,0],resource_count:1},p2:{resources:[0,1,0,0,0],resource_count:1}}");
            as(C,"catan:game/sync");cmd("function catan:tick");
            check("trade_item","items entity "+P1+" hotbar.5 *[minecraft:custom_data~{catan:{action:200}}]");
            q(one,4);
            check("bank_confirm_item","items entity "+P1+" hotbar.6 *[minecraft:custom_data~{catan:{action:352}}]");
            check("no_discard_undo_in_bank","items entity "+P1+" hotbar.5 *[minecraft:custom_data~{catan:{action:200}}]");
            one.lookAt(Anchor.EYES,one.getEyePosition().add(0,1,0));
            int before=one.shown;q(one,5);
            eq("miss_opens_names",one.shown,before+1);
            eq("partner_count",((MultiActionDialog)one.lastDialog).actions().size(),1);
            button(one,502);
            eq("named_partner",cmd("scoreboard players get "+P1+" ca_partner"),2);
            check("trading_replaces_bank_controls","items entity "+P1+" hotbar.6 *[minecraft:custom_data~{catan:{action:29}}]");
            as(P1,"cardtable:dialog/close");
            one.lookAt(Anchor.EYES,two.position().add(0,1,0));
            before=one.shown;q(one,5);
            eq("aimed_partner",cmd("scoreboard players get "+P1+" ca_partner"),2);
            eq("trade_editor_shown",one.shown,before+1);
            eq("public_players",cmd("data get storage catan:ui public.extra"),2);
            eq("offer_controls",((MultiActionDialog)one.lastDialog).actions().size(),21);
            int cleared=one.observedConnection.clearedDialogs;
            button(one,1000);button(one,350);
            eq("empty_request_reopens_editor",one.shown,before+3);
            eq("invalid_offer_keeps_wood",cmd("scoreboard players get "+P1+" ca_g0"),1);
            check("invalid_offer_explained","data storage catan:ui {phase:\"fimel_card.game.21.catan.game.illegal.value_009\"}");
            eq("editing_keeps_cursor",one.observedConnection.clearedDialogs,cleared);
            button(one,1021);button(one,350);
            eq("sent_offer_closes",one.observedConnection.clearedDialogs,cleared+1);
            check("one_wood_for_one_brick","data entity "+C+" data.catan.trade{from:1,to:2,offer:[1,0,0,0,0],want:[0,1,0,0,0]}");
            q(one,5);
            eq("sender_can_only_revoke",((MultiActionDialog)one.lastDialog).actions().size(),1);
            before=two.shown;q(two,5);
            eq("recipient_sees_quote",two.shown,before+1);
            cleared=two.observedConnection.clearedDialogs;button(two,360);
            eq("accept_closes",two.observedConnection.clearedDialogs,cleared+1);
            cleared=one.observedConnection.clearedDialogs;button(one,361);
            eq("stale_quote_closes",one.observedConnection.clearedDialogs,cleared+1);
            check("stale_quote_explained","data storage catan:hud incoming{translate:\"fimel_card.game.21.catan.ui.stale.text_001\"}");
            check("exchange_completed","data entity "+C+" data.catan{p1:{resources:[0,1,0,0,0]},p2:{resources:[1,0,0,0,0]}}");
            settle();
            two.lookAt(Anchor.EYES,one.position().add(0,1,0));
            q(two,5);button(two,1000);button(two,1021);button(two,1021);button(two,350);
            check("off_turn_offer","data entity "+C+" data.catan.trade{from:2,to:1}");
            q(one,5);before=one.shown;button(one,360);
            eq("short_accept_keeps_quote_open",one.shown,before+1);
            check("short_accept_no_payment","data entity "+C+" data.catan{p1:{resources:[0,1,0,0,0]},p2:{resources:[1,0,0,0,0]}}");
            button(one,361);
            eq("refusal_clears_quote",cmd("execute if data entity "+C+" data.catan.trade")>0?1:0,0);
            q(one,6);settle();
            eq("next_player",cmd("scoreboard players get "+C+" ca_turn"),2);
            finishGame();
            System.out.println("SGS_PLAY_FINISHED "+passed);helper.succeed();
        } catch(Throwable error) {
            error.printStackTrace();System.out.println("SGS_PLAY_FAILED "+error.getMessage());helper.fail(error.toString());
        }
    }
}
