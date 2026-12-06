import java.util.Set;
import java.util.TreeSet;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import net.minecraft.core.registries.Registries;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.dialog.body.PlainMessage;

/** Public picker and meme/voice cursor regressions in disposable real-player plumbing. */
public final class GamePickerPlayTest extends SanguoshaPlayTest {
    public static void main(String[] args) throws Exception {
        registerLoader(new GamePickerPlayTest());
        net.minecraft.gametest.Main.main(args);
    }
    @Override public void load(BiConsumer<ResourceKey<Consumer<GameTestHelper>>,Consumer<GameTestHelper>> sink) {
        sink.accept(ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("sgs_playtest:players")),this::runPicker);
    }
    void collect(Component component,Set<Integer> ids) {
        for(char ch:component.getString().toCharArray()) {
            int offset=ch-0xE600;
            if(offset>=8&&offset<64*8&&offset%8==0)ids.add(offset/8);
        }
    }
    Set<Integer> icons(ObservedPlayer player) {
        Set<Integer> result=new TreeSet<>();
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message)collect(message.contents(),result);
        return result;
    }
    void expect(String name,ObservedPlayer player,Integer... ids) {
        Set<Integer> actual=icons(player),expected=new TreeSet<>(java.util.List.of(ids));
        if(!actual.equals(expected))throw new AssertionError(name+": "+actual+" != "+expected);
        passed++;System.out.println("SGS_PLAY_PASS "+name);
    }
    void open(ObservedPlayer player,String selector) {
        cmd("tag @a remove ct.switch_actor");cmd("tag "+selector+" add ct.switch_actor");
        as(C,"cardtable:menu/next_game");cmd("tag "+selector+" remove ct.switch_actor");
    }
    String action(ObservedPlayer player,String selector,int code) {
        int base=cmd("scoreboard players get "+selector+" ct_pick_base");
        return publishedCommand(player,"set "+(base+code));
    }
    void click(ObservedPlayer player,String selector,int code) {
        keepOpen(player,"picker_before_"+code);
        int cleared=player.observedConnection.clearedDialogs;
        command(player.createCommandSourceStack(),action(player,selector,code));
        as(selector,"cardtable:menu/picker/handle");
        if(code>=30)eq("picker_filter_"+code+"_no_clear",player.observedConnection.clearedDialogs,cleared);
    }
    void keepOpen(ObservedPlayer player,String label) {
        eq(label+"_client_keeps_window",player.lastDialog.common().afterAction()==net.minecraft.server.dialog.DialogAction.NONE?1:0,1);
    }
    void aboutChecks() {
        int before=one.shown,nonce=cmd("scoreboard players get "+P1+" ct_pick_base");
        click(one,P1,49);
        eq("about_opens_in_same_callback",one.shown,before+1);
        eq("about_replaces_previous_nonce",cmd("scoreboard players get "+P1+" ct_pick_base")!=nonce?1:0,1);
        keepOpen(one,"about");
        String text=one.lastDialog.common().body().stream().filter(b->b instanceof PlainMessage).map(b->((PlainMessage)b).contents().getString()).collect(java.util.stream.Collectors.joining());
        eq("about_names_both_authors",text.contains("歪浪Ylong")&&text.contains("水晶Cesmos")?1:0,1);
        var about=(net.minecraft.server.dialog.MultiActionDialog)one.lastDialog;
        eq("about_four_website_buttons",about.actions().size(),4);
        String[] urls={"https://studiofimel.com/works","https://qm.qq.com/q/WVvNr3OocQ","https://discord.gg/FNPQY5wCGS","https://space.bilibili.com/313686648"};
        for(int i=0;i<urls.length;i++) {
            var event=about.actions().get(i).action().orElseThrow().createAction(java.util.Map.of()).orElseThrow();
            eq("about_native_url_"+i,event instanceof net.minecraft.network.chat.ClickEvent.OpenUrl link&&link.uri().toString().equals(urls[i])?1:0,1);
        }
        int own=cmd("scoreboard players get "+P1+" ct_pick_base");
        click(two,P2,49);
        eq("other_author_window_preserves_own_nonce",cmd("scoreboard players get "+P1+" ct_pick_base"),own);
        click(one,P1,50);expect("about_return_preserves_filtered_games",one,3,19);
        eq("about_return_preserves_kind",cmd("scoreboard players get "+P1+" ct_pick_kind"),1);
        eq("about_return_preserves_count",cmd("scoreboard players get "+P1+" ct_pick_count"),0);
        click(two,P2,50);eq("other_about_return_preserves_all_games",icons(two).size(),24);
    }
    void memeClick(int code,boolean replacement,String label) {
        keepOpen(one,label);
        int cleared=one.observedConnection.clearedDialogs,shown=one.shown;
        command(one.createCommandSourceStack(),publishedCommand(one,"set "+code));
        as(P1,"cardtable:meme/tick");
        eq(label+"_no_clear",one.observedConnection.clearedDialogs,cleared);
        eq(label+"_refresh",one.shown,shown+(replacement?1:0));
        keepOpen(one,label+"_after");
    }
    String publishedCommand(ObservedPlayer player,String match) {
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message) {
            String command=textCommand(message.contents(),match);if(command!=null)return command;
        }
        var buttons=new java.util.ArrayList<net.minecraft.server.dialog.ActionButton>();
        if(player.lastDialog instanceof net.minecraft.server.dialog.MultiActionDialog multi) {
            buttons.addAll(multi.actions());multi.exitAction().ifPresent(buttons::add);
        }
        if(player.lastDialog instanceof net.minecraft.server.dialog.NoticeDialog notice)buttons.add(notice.action());
        for(var button:buttons)if(button.action().isPresent()) {
            var event=button.action().get().createAction(java.util.Map.of());
            if(event.isPresent()&&event.get() instanceof net.minecraft.network.chat.ClickEvent.RunCommand run&&run.command().endsWith(match))return run.command();
        }
        throw new AssertionError("No published action for "+match);
    }
    void memeChecks() {
        as(P1,"cardtable:meme/meme_dialog");
        memeClick(201,true,"meme_open_pictures");
        memeClick(3001,true,"meme_next_picture_page");
        memeClick(3002,true,"meme_last_picture_page");
        memeClick(49,false,"meme_send_picture");
        memeClick(50,false,"meme_picture_cooldown");
        memeClick(3001,true,"meme_previous_picture_page");
        memeClick(3000,true,"meme_first_picture_page");
        memeClick(200,true,"meme_back_to_categories");
        memeClick(202,true,"meme_open_voices");
        memeClick(4001,true,"meme_next_voice_page");
        memeClick(1017,false,"meme_send_voice");
        memeClick(1018,false,"meme_voice_cooldown");
        memeClick(4000,true,"meme_first_voice_page");
        memeClick(200,true,"meme_voice_back_to_categories");
        int cleared=one.observedConnection.clearedDialogs;
        command(one.createCommandSourceStack(),publishedCommand(one,"trigger ct_ui_close set 1"));
        as(P1,"cardtable:dialog/close");
        eq("meme_close_button_closes_once",one.observedConnection.clearedDialogs,cleared+1);
    }
    void runPicker(GameTestHelper helper) {
        try {
            server=helper.getLevel().getServer();cmd("function cardtable:load");
            one=player(helper,"Picker_One");two=player(helper,"Picker_Two");
            one.addTag("sgs.test.p1");two.addTag("sgs.test.p2");
            cmd("forceload add 0 0");cmd("fill -5 78 -5 5 78 5 minecraft:stone");
            cmd("tp "+P1+" 0 79 -3");cmd("tp "+P2+" 0 79 3");as(P1,"cardtable:admin/create_safe");
            cmd("scoreboard players set "+C+" ct_game 1");
            cmd("scoreboard players set "+C+" ct_capacity 8");
            int table=cmd("scoreboard players get "+C+" ct_id");
            for(String p:java.util.List.of(P1,P2)) {
                cmd("tag "+p+" add ct.player");cmd("scoreboard players set "+p+" ct_id "+table);
            }
            open(one,P1);
            eq("initial_directory_has_24_icons",icons(one).size(),24);
            eq("author_filters_and_icons_use_three_widgets",one.lastDialog.common().body().size(),3);
            var header=(PlainMessage)one.lastDialog.common().body().get(1);
            eq("three_filter_lines_share_one_widget",header.contents().getString().split("\n",-1).length,3);
            check("last_icon_row_uses_four_pixel_baseline_gap","data storage cardtable:picker row.contents.extra[{font:\"card:game_icons/row_3\"}]");
            eq("kind_defaults_all",cmd("scoreboard players get "+P1+" ct_pick_kind"),0);
            eq("count_defaults_all",cmd("scoreboard players get "+P1+" ct_pick_count"),0);
            int before=one.shown;click(one,P1,31);
            eq("filter_click_immediately_refreshes",one.shown,before+1);
            expect("cooperative_includes_hanabi_and_ito",one,3,19);
            String stale=action(one,P1,41);
            click(one,P1,42);expect("two_player_cooperative",one,3,19);
            int saved=cmd("scoreboard players get "+P1+" ct_pick_base");
            open(two,P2);eq("other_player_opens_unfiltered",icons(two).size(),24);
            eq("other_player_keeps_first_nonce",cmd("scoreboard players get "+P1+" ct_pick_base"),saved);
            click(one,P1,41);expect("cooperative_solo_is_empty",one);
            eq("first_filter_stays_after_other_player_open",cmd("scoreboard players get "+P1+" ct_pick_kind"),1);
            eq("second_player_filter_is_independent",cmd("scoreboard players get "+P2+" ct_pick_kind"),0);
            click(one,P1,40);expect("count_all_preserves_kind",one,3,19);
            aboutChecks();
            click(one,P1,32);eq("competitive_excludes_pure_coop",icons(one).contains(3)?1:0,0);
            eq("mixed_mode_game_in_competitive",icons(one).contains(19)?1:0,1);
            click(one,P1,43);eq("sgs_three_players_is_not_supported",icons(one).contains(24)?1:0,0);
            eq("three_player_catan_visible",icons(one).contains(21)?1:0,1);
            click(one,P1,47);expect("seven_player_competitive",one,2,5,6,8,10,11,16,19,24);
            click(one,P1,30);click(one,P1,41);expect("solo_lists_only_games_with_bots",one,10,12,13,14,15,18,20);
            open(one,P1);eq("reopening_resets_kind",cmd("scoreboard players get "+P1+" ct_pick_kind"),0);
            eq("reopening_resets_count",cmd("scoreboard players get "+P1+" ct_pick_count"),0);
            click(one,P1,31);
            int base=cmd("scoreboard players get "+P1+" ct_pick_base");
            command(one.createCommandSourceStack(),"trigger ct_game_pick set "+(base+21));
            as(P1,"cardtable:menu/picker/handle");
            eq("forged_hidden_game_cannot_switch",cmd("scoreboard players get "+C+" ct_game"),1);
            eq("forged_choice_invalidates_session",cmd("scoreboard players get "+P1+" ct_pick_table"),-999);
            open(one,P1);command(one.createCommandSourceStack(),stale);as(P1,"cardtable:menu/picker/handle");
            eq("stale_filter_cannot_switch_game",cmd("scoreboard players get "+C+" ct_game"),1);
            eq("stale_filter_invalidates_session",cmd("scoreboard players get "+P1+" ct_pick_table"),-999);
            cmd("scoreboard players set "+C+" ct_capacity 4");open(one,P1);click(one,P1,45);
            expect("four_seat_table_cannot_filter_five_humans",one);
            click(one,P1,44);expect("four_human_supported_games",one,1,2,3,4,5,6,7,8,9,10,11,15,17,18,19,21,22,23,24);
            open(one,P1);click(one,P1,31);click(one,P1,3);
            eq("published_icon_selects_game",cmd("scoreboard players get "+C+" ct_game"),3);
            eq("selection_consumes_picker_session",cmd("scoreboard players get "+P1+" ct_pick_table"),-999);
            open(one,P1);String pending=action(one,P1,31);cmd("scoreboard players set "+C+" ct_state 1");
            command(one.createCommandSourceStack(),pending);as(P1,"cardtable:menu/picker/handle");
            eq("started_table_rejects_old_filter",cmd("scoreboard players get "+C+" ct_game"),3);
            eq("started_table_invalidates_picker",cmd("scoreboard players get "+P1+" ct_pick_table"),-999);
            memeChecks();
            System.out.println("SGS_PLAY_FINISHED "+passed);helper.succeed();
        } catch(Throwable error) {
            error.printStackTrace();System.out.println("SGS_PLAY_FAILED "+error.getMessage());helper.fail(error.toString());
        }
    }
}
