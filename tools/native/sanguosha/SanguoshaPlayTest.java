import java.util.List;
import java.util.UUID;
import java.util.Optional;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import net.minecraft.core.registries.Registries;
import net.minecraft.core.Holder;
import net.minecraft.server.dialog.Dialog;
import net.minecraft.server.dialog.NoticeDialog;
import net.minecraft.server.dialog.body.PlainMessage;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.network.chat.Style;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.gametest.framework.TestFunctionLoader;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ClientInformation;
import net.minecraft.server.network.CommonListenerCookie;
import net.minecraft.network.Connection;
import net.minecraft.network.protocol.PacketFlow;
import net.minecraft.network.protocol.Packet;
import net.minecraft.network.protocol.common.ClientboundClearDialogPacket;
import io.netty.channel.ChannelFutureListener;
import io.netty.channel.embedded.EmbeddedChannel;
import com.mojang.authlib.GameProfile;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.GameType;

/** Real server players, inventory and dialog callbacks in a disposable world. */
public class SanguoshaPlayTest extends TestFunctionLoader {
    static final String C="@e[type=minecraft:marker,tag=ct.controller,limit=1]";
    static final String A="@e[type=minecraft:marker,tag=sgs.part,scores={sgs_seat=1},limit=1]";
    static final String T="@e[type=minecraft:marker,tag=sgs.part,scores={sgs_seat=3},limit=1]";
    static final String P1="@a[tag=sgs.test.p1,limit=1]",P2="@a[tag=sgs.test.p2,limit=1]";
    MinecraftServer server;
    ObservedPlayer one,two;
    int passed;

    static final class ObservedPlayer extends ServerPlayer {
        int shown;
        Dialog lastDialog;
        ObservedConnection observedConnection;
        ObservedPlayer(MinecraftServer server,GameTestHelper helper,GameProfile profile) {
            super(server,helper.getLevel(),profile,ClientInformation.createDefault());
        }
        @Override public void openDialog(Holder<Dialog> dialog) {
            shown++;lastDialog=dialog.value();super.openDialog(dialog);
        }
    }

    static final class ObservedConnection extends Connection {
        int clearedDialogs;
        int subtitles,particles,recordSounds,stoppedSounds;
        float lastRecordVolume;
        final List<Component> chat=new ArrayList<>();
        final List<Component> titles=new ArrayList<>(), subtitleTexts=new ArrayList<>();
        ObservedConnection() {super(PacketFlow.SERVERBOUND);}
        @Override public void send(Packet<?> packet,ChannelFutureListener listener,boolean flush) {
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundSetTitleTextPacket title)titles.add(title.text());
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundSetSubtitleTextPacket subtitle)subtitleTexts.add(subtitle.text());
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundSystemChatPacket message && !message.overlay())chat.add(message.content());
            if(packet instanceof ClientboundClearDialogPacket)clearedDialogs++;
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundSetSubtitleTextPacket)subtitles++;
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundLevelParticlesPacket)particles++;
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundStopSoundPacket)stoppedSounds++;
            if(packet instanceof net.minecraft.network.protocol.game.ClientboundSoundPacket sound && sound.getSource()==net.minecraft.sounds.SoundSource.RECORDS) {recordSounds++;lastRecordVolume=sound.getVolume();}
            super.send(packet,listener,flush);
        }
    }

    ObservedPlayer player(GameTestHelper helper,String name) {
        // GameTestHelper's convenience method gives every player the same
        // profile name, which would make them share Minecraft scoreboard data.
        GameProfile profile=new GameProfile(UUID.randomUUID(),name);
        return connect(helper,profile);
    }
    ObservedPlayer connect(GameTestHelper helper,GameProfile profile) {
        ObservedPlayer player=new ObservedPlayer(server,helper,profile);
        ObservedConnection connection=new ObservedConnection();player.observedConnection=connection;
        new EmbeddedChannel(connection);
        server.getPlayerList().placeNewPlayer(connection,player,CommonListenerCookie.createInitial(profile,false));
        return player;
    }
    ObservedPlayer reconnect(GameTestHelper helper,ObservedPlayer previous) {
        // GameTest does not write playerdata files. Restore only the entity
        // tags a normal login would load; UUID, scoreboard and production
        // session reconciliation remain unchanged.
        ObservedPlayer next=connect(helper,previous.getGameProfile());
        for(String tag:previous.entityTags())next.addTag(tag);
        return next;
    }

    public static void main(String[] args) throws Exception {
        registerLoader(new SanguoshaPlayTest());
        net.minecraft.gametest.Main.main(args);
    }
    @Override public void load(BiConsumer<ResourceKey<Consumer<GameTestHelper>>,Consumer<GameTestHelper>> sink) {
        sink.accept(ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("sgs_playtest:players")),this::run);
    }
    int command(CommandSourceStack source,String text) {
        AtomicInteger result=new AtomicInteger(-999);
        server.getCommands().performPrefixedCommand(source.withSuppressedOutput().withCallback((ok,n)->result.set(ok?n:-999)),text);
        return result.get();
    }
    int cmd(String text) {return command(server.createCommandSourceStack(),text);}
    void as(String selector,String function) {cmd("execute as "+selector+" at @s run function "+function);}
    void check(String name,String condition) {
        if(cmd("execute if "+condition)<1) throw new AssertionError(name+" ["+condition+"]");
        passed++;System.out.println("SGS_PLAY_PASS "+name);
    }
    void eq(String name,int actual,int expected) {
        if(actual!=expected)throw new AssertionError(name+": "+actual+" != "+expected);
        passed++;System.out.println("SGS_PLAY_PASS "+name);
    }
    void pump(int n) {for(int i=0;i<n;i++)as(C,"sanguosha:engine/tick");}
    String textCommand(Component text,String match) {
        if(text.getStyle().getClickEvent() instanceof ClickEvent.RunCommand click && (text.getString().contains(match)||click.command().contains(match)))return click.command();
        for(Component child:text.getSiblings()) {String command=textCommand(child,match);if(command!=null)return command;}
        return null;
    }
    String dialogCommand(ObservedPlayer player,String match) {
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message) {
            String command=textCommand(message.contents(),match);if(command!=null)return command;
        }
        throw new AssertionError("No published text action for "+match);
    }
    Style dialogSegmentStyle(ObservedPlayer player,String name) {
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message) {
            Optional<Style> found=message.contents().visit((style,text)->text.contains(name)?Optional.of(style):Optional.empty(),Style.EMPTY);
            if(found.isPresent())return found.get();
        }
        throw new AssertionError("No rendered name segment for "+name);
    }
    void clickName(ObservedPlayer player,String selector,String name,boolean selected) {
        Style style=dialogSegmentStyle(player,name);
        if(!(style.getClickEvent() instanceof ClickEvent.RunCommand click))throw new AssertionError("Name overrides target command: "+style);
        eq("target_name_color_"+passed,style.getColor().getValue(),selected?0xffff55:0xffffff);
        int cleared=player.observedConnection.clearedDialogs,shown=player.shown;
        command(player.createCommandSourceStack(),click.command());
        as(selector,"sanguosha:ui/receive");
        eq("name_refresh_has_no_close_packet_"+passed,player.observedConnection.clearedDialogs,cleared);
        eq("name_refresh_is_sent_in_same_callback_"+passed,player.shown,shown+1);
    }
    void cardColour(ObservedPlayer player,int code,int colour,String label) {
        java.util.List<Style> slices=new java.util.ArrayList<>();
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message)
            message.contents().visit((style,text)->{
                if(!text.isEmpty() && style.getClickEvent() instanceof ClickEvent.RunCommand click
                    && click.command().startsWith("trigger sgs_ui set ")
                    && Integer.parseInt(click.command().substring("trigger sgs_ui set ".length()))%10000==code)
                    slices.add(style);
                return Optional.empty();
            },Style.EMPTY);
        eq(label+"_eight_slices",slices.size(),8);
        for(int i=0;i<slices.size();i++)eq(label+"_slice_"+i,slices.get(i).getColor().getValue(),colour);
    }
    void chooseSetting(String label) {
        command(one.createCommandSourceStack(),dialogCommand(one,label));
        cmd("function sanguosha:system/tick");
    }
    void openGallery(ObservedPlayer player,String label) {
        if(!(player.lastDialog instanceof net.minecraft.server.dialog.MultiActionDialog menu))throw new AssertionError("Gallery menu is not multi_action");
        var button=menu.actions().stream().filter(b->b.button().label().getString().equals("卡牌图鉴")).findFirst().orElseThrow();
        var click=button.action().orElseThrow().createAction(java.util.Map.of()).orElseThrow();
        if(!(click instanceof ClickEvent.RunCommand run))throw new AssertionError("Gallery requires a player trigger");
        eq(label+"_entry_uses_player_trigger",run.command().startsWith("trigger sgs_gallery set ")?1:0,1);
        command(player.createCommandSourceStack(),run.command());cmd("function sanguosha:system/tick");
        eq(label+"_opens_gallery",player.lastDialog.common().title().getString().equals("三国杀 · 卡牌图鉴")?1:0,1);
    }
    void returnFromGallery(ObservedPlayer player,String title) {
        var gallery=(NoticeDialog)player.lastDialog;
        var click=gallery.action().action().orElseThrow().createAction(java.util.Map.of()).orElseThrow();
        if(!(click instanceof ClickEvent.RunCommand run))throw new AssertionError("Gallery return action missing");
        command(player.createCommandSourceStack(),run.command());cmd("function sanguosha:system/tick");
        eq("gallery_returns_to_"+title,player.lastDialog.common().title().getString().equals("三国杀 · "+title)?1:0,1);
    }
    void checkGallery(ObservedPlayer player) {
        java.util.Set<String> models=new java.util.HashSet<>();int[] fragments={0};
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message)
            message.contents().visit((style,text)->{
                String font=style.getFont() instanceof net.minecraft.network.chat.FontDescription.Resource r?r.id().toString():"";
                if(!font.startsWith("card:sanguosha/"))return Optional.<Boolean>empty();
                if(!(style.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText))throw new AssertionError("Missing gallery hover");
                if(style.getClickEvent()!=null)throw new AssertionError("Gallery card can run commands");
                fragments[0]++;
                for(int code:text.codePoints().toArray()) {
                    int base=font.endsWith("/dialog")?0xE400:font.endsWith("/hero_dialog")?0xEC00:0xA000;
                    int count=font.endsWith("/dialog")?43:font.endsWith("/hero_dialog")?45:117;
                    int slices=font.endsWith("/inspect")?16:8;
                    if(code>=base&&code<base+count*slices&&(code-base)%slices==0)models.add(font+":"+(code-base)/slices);
                }
                return Optional.<Boolean>empty();
            },Style.EMPTY);
        eq("gallery_has_all_117_unique_faces",models.size(),117);
        eq("gallery_all_1136_strips_have_readonly_hovers",fragments[0],1136);
        Component merged=Component.empty();
        for(var body:player.lastDialog.common().body())if(body instanceof PlainMessage message)((net.minecraft.network.chat.MutableComponent)merged).append(message.contents());
        hover("gallery_slash_explanation",merged,"", "攻击范围内");
        hover("gallery_chain_same_source_amount_element",merged,"", "同来源、同数值、同属性");
        hover("gallery_hero_complete_skills",merged,"", "【武圣】");
        for(String kingdom:List.of("魏","蜀","吴","群"))hover("gallery_kingdom_"+kingdom,merged,"","阵营："+kingdom+"势力");
        hover("gallery_last_card_explanation",merged,"", "紫骍");
        hover("gallery_health_explanation",merged,"", "濒死");
        eq("gallery_does_not_pause_game",player.lastDialog.common().pause()?1:0,0);
    }
    void click(ServerPlayer player,String selector,int code) {
        as(selector,"sanguosha:ui/open");
        clickCurrent(player,selector,code);
    }
    void clickCurrent(ServerPlayer player,String selector,int code) {
        int nonce=cmd("scoreboard players get "+selector+" sgs_nonce");
        if(nonce<1)throw new AssertionError("Window did not open for "+selector);
        command(player.createCommandSourceStack(),"trigger sgs_ui set "+(nonce*10000+code));
        as(selector,"sanguosha:ui/receive");
    }
    void continuousClick(ObservedPlayer player,String selector,int code,String label) {
        int cleared=player.observedConnection.clearedDialogs,shown=player.shown;
        clickCurrent(player,selector,code);
        eq(label+"_no_close_packet",player.observedConnection.clearedDialogs,cleared);
        eq(label+"_same_callback_refresh",player.shown,shown+1);
    }
    void sync(){as(P1,"sanguosha:input/sync");as(P2,"sanguosha:input/sync");}
    void emptySeat(int table,int seat,String label) {
        eq(label+"_no_cards_or_interactions_"+seat,cmd("execute if entity @e[tag=sgs.visual,scores={ct_id="+table+",sgs_vid="+(seat*20)+".."+(seat*20+19)+"}]"),-999);
        eq(label+"_no_caption_"+seat,cmd("execute if entity @e[tag=sgs.visual,scores={ct_id="+table+",sgs_vid="+(seat*20+1010)+"}]"),-999);
    }
    void poseParticipant(int table,int seat) {
        cmd("summon minecraft:marker 0 79 0 {Tags:[\"sgs.part\",\"sgs.pose_fixture\",\"sgs.pose_new\"],data:{sgs:{hero:{},equipment:{},judges:[]}}}");
        cmd("scoreboard players set @e[tag=sgs.pose_new,limit=1] ct_id "+table);
        cmd("scoreboard players set @e[tag=sgs.pose_new,limit=1] sgs_seat "+seat);
        cmd("scoreboard players set @e[tag=sgs.pose_new,limit=1] sgs_alive 1");
        cmd("data modify entity @e[tag=sgs.pose_new,limit=1] data.sgs.hero set from entity "+A+" data.sgs.hero");
        cmd("tag @e[tag=sgs.pose_new] remove sgs.pose_new");
    }
    void aimAt(net.minecraft.world.phys.Vec3 point) {
        one.lookAt(net.minecraft.commands.arguments.EntityAnchorArgument.Anchor.EYES,point);
        cmd("scoreboard players set "+P1+" sgs_aim 0");cmd("scoreboard players set "+P1+" sgs_aimttl 0");
        as(C,"sanguosha:system/context");as(C,"sanguosha:targeting/tick");
    }
    net.minecraft.world.entity.Display.ItemDisplay tabletop(GameTestHelper helper,int seat) {
        cmd("tag @e[tag=sgs.pose_test] remove sgs.pose_test");
        cmd("tag @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid="+(seat*20)+"},limit=1] add sgs.pose_test");
        for(var entity:helper.getLevel().getAllEntities())
            if(entity instanceof net.minecraft.world.entity.Display.ItemDisplay display && display.entityTags().contains("sgs.pose_test"))return display;
        throw new AssertionError("Missing tabletop card for seat "+seat);
    }
    void tabletopOrientation(GameTestHelper helper,int capacity,String label) throws Exception {
        tabletopOrientation(helper,capacity,label,false);
    }
    void tabletopOrientation(GameTestHelper helper,int capacity,String label,boolean chained) throws Exception {
        var method=net.minecraft.world.entity.Display.class.getDeclaredMethod("createTransformation",net.minecraft.network.syncher.SynchedEntityData.class);
        method.setAccessible(true);
        for(int seat=1;seat<=capacity;seat++) {
            var display=tabletop(helper,seat);
            var transform=(com.mojang.math.Transformation)method.invoke(null,display.getEntityData());
            // Vanilla fixed DisplayRenderer applies -entityYaw, then the NBT
            // transformation; ItemDisplayRenderer adds 180 degrees around Y.
            var matrix=new org.joml.Matrix4f().rotationY((float)Math.toRadians(-display.getYRot()))
                .mul(transform.getMatrix()).rotateY((float)Math.PI);
            var front=matrix.transformDirection(new org.joml.Vector3f(0,0,-1)).normalize();
            var top=matrix.transformDirection(new org.joml.Vector3f(0,1,0)).normalize();
            // Expected directions come from the public chair sides, not the
            // visual generator's yaw values or quaternion constants.
            int side=capacity==8?(seat-1)/2:seat-1;
            var inward=switch(side) {
                case 0 -> new org.joml.Vector3f(0,0,1);
                case 1 -> new org.joml.Vector3f(-1,0,0);
                case 2 -> new org.joml.Vector3f(0,0,-1);
                default -> new org.joml.Vector3f(1,0,0);
            };
            if(chained)inward=new org.joml.Vector3f(-inward.z,0,inward.x);
            eq(label+"_front_faces_up_"+seat,front.y>.9999f?1:0,1);
            eq(label+"_top_faces_table_center_"+seat,top.dot(inward)>.9999f?1:0,1);
        }
    }
    void chainPoseChecks(GameTestHelper helper,int capacity) throws Exception {
        String label="chain_pose_"+capacity;
        UUID original=tabletop(helper,1).getUUID();
        cmd("scoreboard players set @e[tag=sgs.board] sgs_chain 1");
        for(int i=0;i<3;i++)as(C,"sanguosha:visual/refresh");
        tabletopOrientation(helper,capacity,label+"_repeated_refresh",true);
        eq(label+"_keeps_display_identity",tabletop(helper,1).getUUID().equals(original)?1:0,1);
        check(label+"_role_stays_upright","data entity @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=21},limit=1] {Rotation:[0f,0f]}");
        int table=cmd("scoreboard players get "+C+" ct_id");
        String hit="@e[type=minecraft:interaction,tag=sgs.visual,scores={ct_id="+table+",sgs_vid=20},limit=1]";
        check(label+"_hit_covers_horizontal_card","data entity "+hit+" {response:1b}");
        int width=cmd("data get entity "+hit+" width 10000");
        eq(label+"_expanded_hit_width",width>=(capacity==4?2998:3398)?1:0,1);
        var card=tabletop(helper,1);
        int x=(int)Math.floor(card.getX()*64),z=(int)Math.floor(card.getZ()*64);
        // Seat 1's long edge points along X only while chained. This point
        // lies outside the upright card but inside the horizontal one.
        cmd("scoreboard players set #ray_x sgs_ctx "+(x+9));cmd("scoreboard players set #ray_z sgs_ctx "+z);
        cmd("scoreboard players set #aim_found sgs_ctx 0");as("@e[tag=sgs.pose_test,limit=1]","sanguosha:targeting/card");
        eq(label+"_aim_hits_horizontal_edge",cmd("scoreboard players get #aim_found sgs_ctx"),1);
        cmd("scoreboard players set @e[tag=sgs.board] sgs_chain 0");as(C,"sanguosha:visual/refresh");
        tabletopOrientation(helper,capacity,label+"_released");
        width=cmd("data get entity "+hit+" width 10000");
        eq(label+"_hit_width_restored",width<(capacity==4?2000:2200)?1:0,1);
        tabletop(helper,1);cmd("scoreboard players set #aim_found sgs_ctx 0");
        as("@e[tag=sgs.pose_test,limit=1]","sanguosha:targeting/card");
        eq(label+"_released_edge_no_longer_hits",cmd("scoreboard players get #aim_found sgs_ctx"),0);
    }
    Component chat(ObservedPlayer player,String contains) {
        var messages=player.observedConnection.chat;
        for(int i=messages.size()-1;i>=0;i--)if(messages.get(i).getString().contains(contains))return messages.get(i);
        throw new AssertionError("Missing chat message: "+contains);
    }
    Style segment(Component message,String contains) {
        return message.visit((style,text)->text.contains(contains)?Optional.of(style):Optional.empty(),Style.EMPTY)
            .orElseThrow(()->new AssertionError("Missing visible chat segment: "+contains));
    }
    void hudPresentationChecks() {
        cmd("scoreboard players operation #test_role sgs_ctx = "+T+" sgs_role");
        cmd("scoreboard players operation #test_mode sgs_ctx = "+C+" sgs_mode");
        cmd("scoreboard players operation #test_alive sgs_ctx = "+T+" sgs_alive");
        cmd("scoreboard players operation #test_face sgs_ctx = "+T+" sgs_face");
        cmd("data modify storage sanguosha:test hero_name set from entity "+T+" data.sgs.hero.name");
        cmd("data modify entity "+T+" data.sgs.hero.name set value \"张飞\"");
        cmd("scoreboard players set "+C+" sgs_mode 0");
        cmd("scoreboard players set #viewer_seat sgs_ctx 3");
        String[] names={"主公","忠臣","反贼","内奸"},colors={"red","yellow","green","blue"};
        int[] rgb={0xff5555,0xffff55,0x55ff55,0x5555ff};
        for(int i=0;i<names.length;i++) {
            cmd("scoreboard players set "+T+" sgs_role "+(i+1));
            as(T,"sanguosha:hud/row");
            check("hud_role_color_"+(i+1),"data storage sanguosha:hud header.extra[{text:\""+names[i]+"\",color:\""+colors[i]+"\"}]");
            check("hud_hero_is_white_"+(i+1),"data storage sanguosha:hud header.extra[{text:\"张飞\",color:\"white\"}]");
            as(T,"sanguosha:feedback/reveal_role");
            Component line=one.observedConnection.chat.getLast();
            eq("revealed_hero_has_no_snbt_quotes_"+(i+1),line.getString().equals("SGS_Test_Two · 张飞 · "+names[i])?1:0,1);
            eq("revealed_role_color_"+(i+1),segment(line,names[i]).getColor().getValue(),rgb[i]);
        }
        cmd("scoreboard players set "+T+" sgs_alive 0");cmd("scoreboard players set "+T+" sgs_face 1");
        as(T,"sanguosha:hud/row");
        check("hud_death_is_readable_red","data storage sanguosha:hud header.extra[{text:\" 阵亡\",color:\"red\"}]");
        check("hud_facedown_is_readable_aqua","data storage sanguosha:hud header.extra[{text:\" 翻面\",color:\"aqua\"}]");
        cmd("scoreboard players operation "+T+" sgs_role = #test_role sgs_ctx");
        cmd("scoreboard players operation "+C+" sgs_mode = #test_mode sgs_ctx");
        cmd("scoreboard players operation "+T+" sgs_alive = #test_alive sgs_ctx");
        cmd("scoreboard players operation "+T+" sgs_face = #test_face sgs_ctx");
        cmd("data modify entity "+T+" data.sgs.hero.name set from storage sanguosha:test hero_name");
        cmd("scoreboard players set #viewer_seat sgs_ctx 1");
    }
    void hover(String name,Component message,String segment,String description) {
        // The prefix "三国杀" also contains "杀"; inspect the actual linked
        // card/skill segment instead of stopping at the unlinked chat prefix.
        boolean found=message.visit((style,text)-> {
            if(text.contains(segment) && style.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText hover
                && hover.value().getString().contains(description))return Optional.of(true);
            return Optional.<Boolean>empty();
        },Style.EMPTY).orElse(false);
        eq(name,found?1:0,1);
    }
    void drop(ServerPlayer player,int slot) {
        player.getInventory().setSelectedSlot(slot);player.drop(false);
        cmd("function sanguosha:system/tick");
    }
    void swap(ServerPlayer player) {
        ItemStack main=player.getMainHandItem(),off=player.getOffhandItem();
        player.setItemInHand(InteractionHand.MAIN_HAND,off);
        player.setItemInHand(InteractionHand.OFF_HAND,main);
    }
    void resetAction() {
        cmd("data modify entity "+C+" data.sgs.queue set value []");
        cmd("data modify entity "+C+" data.sgs.processing set value []");
        cmd("data remove entity "+C+" data.sgs.prompt");
        for(String field:List.of("sgs_wait 0","sgs_phase 4","sgs_turn 1","sgs_aimmode 0","sgs_state 2"))cmd("scoreboard players set "+C+" "+field);
        for(String part:List.of(A,T)) {
            for(String field:List.of("sgs_hp 4","sgs_maxhp 4","sgs_alive 1","sgs_slash 0","sgs_hero 0","sgs_drunk 0"))cmd("scoreboard players set "+part+" "+field);
            cmd("data modify entity "+part+" data.sgs.equipment set value {}");
        }
        cmd("scoreboard players set "+P1+" sgs_aim 3");
        cmd("scoreboard players set "+P1+" sgs_aimttl 50");
    }
    void expansionUiChecks() {
        resetAction();
        for(String part:List.of(A,T)) {
            cmd("data modify entity "+part+" data.sgs.hand set value []");
            cmd("data modify entity "+part+" data.sgs.used set value []");
            cmd("data modify entity "+part+" data.sgs.ext set value {}");
            cmd("data modify entity "+part+" data.sgs.hero set value {skills:[]}");
        }
        cmd("scoreboard players set "+A+" sgs_hero 31");
        cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:catalog heroes[{id:31}]");
        cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:25}]");
        cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:1}]");
        sync();click(one,P1,347);as(P1,"sanguosha:ui/open");
        check("expansion_tianyi_skill_opens_selection","data entity "+C+" data.sgs.prompt{skill:\"tianyi\",prompt_kind:\"skill_select\"}");
        continuousClick(one,P1,403,"expansion_tianyi_target_refresh");
        clickCurrent(one,P1,14);
        check("expansion_pindian_first_real_player","data entity "+C+" data.sgs.prompt{prompt_kind:\"pindian\",actor:1}");
        click(one,P1,125);pump(1);
        check("expansion_pindian_second_real_player","data entity "+C+" data.sgs.prompt{prompt_kind:\"pindian\",actor:3}");
        click(two,P2,101);pump(8);
        check("expansion_pindian_real_clicks_grant_buff","data entity "+A+" data.sgs.ext{tianyi:1b}");
        resetAction();
        for(String part:List.of(A,T))cmd("data modify entity "+part+" data.sgs.used set value []");
        cmd("scoreboard players set "+A+" sgs_hero 27");
        cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:catalog heroes[{id:27}]");
        cmd("data modify entity "+A+" data.sgs.ext set value {}");
        click(one,P1,342);as(P1,"sanguosha:ui/open");clickCurrent(one,P1,403);clickCurrent(one,P1,14);pump(12);
        check("expansion_qiangxi_empty_hand_can_pay_health","score "+A+" sgs_hp matches 3");
        check("expansion_qiangxi_real_dialog_deals_damage","score "+T+" sgs_hp matches 3");
    }
    void conversionChecks() {
        cmd("data modify storage sanguosha:test saved_conversion_hero set from entity "+A+" data.sgs.hero");
        cmd("tp "+P1+" 12 79 9");cmd("tp "+P2+" 12 79 15");
        one.lookAt(net.minecraft.commands.arguments.EntityAnchorArgument.Anchor.EYES,two.getEyePosition());
        // hero, skill button, conversion kind, material, unsuitable material
        for(int[] row:new int[][]{{9,314,1,3,39},{12,318,1,3,19},{16,325,8,39,19},{20,330,19,53,19}}) {
            String label="conversion_"+row[0];
            resetAction();cmd("scoreboard players set "+A+" sgs_hero "+row[0]);
            cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:catalog heroes[{id:"+row[0]+"}]");
            cmd("data modify entity "+A+" data.sgs.hand set value []");
            for(int id:row[4]==39?new int[]{row[3],19,39}:new int[]{row[3],19})cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+id+"}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:4}]");
            cmd("data modify entity "+T+" data.sgs.judges set value []");
            sync();click(one,P1,row[1]);
            check(label+"_click_arms_one_use","score "+P1+" sgs_cast matches "+row[2]);
            as(P1,"sanguosha:input/context");cmd("data modify storage sanguosha:input dropped set value {id:"+row[4]+"}");
            as(P1,"sanguosha:input/play with storage sanguosha:input dropped");
            check(label+"_wrong_material_keeps_selection","score "+P1+" sgs_cast matches "+row[2]);
            cmd("scoreboard players set "+P1+" sgs_aim 0");
            cmd("data modify storage sanguosha:input dropped set value {id:"+row[3]+"}");
            as(P1,"sanguosha:input/context");as(P1,"sanguosha:input/play with storage sanguosha:input dropped");
            check(label+"_invalid_target_keeps_selection","score "+P1+" sgs_cast matches "+row[2]);
            check(label+"_invalid_target_keeps_material","data entity "+A+" data.sgs.hand[{id:"+row[3]+"}]");
            cmd("scoreboard players set "+P2+" sgs_cast 19");
            sync();drop(one,0);
            check(label+"_success_disarms","score "+P1+" sgs_cast matches 0");
            eq(label+"_success_spends_material",cmd("execute if data entity "+A+" data.sgs.hand[{id:"+row[3]+"}]"),-999);
            check(label+"_keeps_other_player_selection","score "+P2+" sgs_cast matches 19");
            cmd("scoreboard players set "+P2+" sgs_cast 0");
            resetAction();cmd("scoreboard players set "+A+" sgs_hero "+row[0]);
            sync();drop(one,0);
            check(label+"_next_card_uses_printed_kind","data entity "+A+" data.sgs.last_play{kind:1,public_label:\"杀\",cards:[{id:19}]}");
            eq(label+"_next_card_is_spent",cmd("execute if data entity "+A+" data.sgs.hand[{id:19}]"),-999);
            resetAction();cmd("scoreboard players set "+A+" sgs_hero "+row[0]);
            click(one,P1,row[1]);
            check(label+"_next_click_rearms","score "+P1+" sgs_cast matches "+row[2]);
            cmd("scoreboard players set "+P1+" sgs_cast 0");
        }
        resetAction();cmd("scoreboard players set "+A+" sgs_hero 12");
        cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:catalog heroes[{id:12}]");
        cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
        sync();click(one,P1,318);cmd("scoreboard players set "+C+" sgs_aimmode 1");drop(one,0);
        check("head_conversion_keeps_mode_until_confirmation","score "+P1+" sgs_cast matches 1");
        check("head_conversion_keeps_material_until_confirmation","data entity "+A+" data.sgs.hand[{id:3}]");
        drop(one,1);one.getInventory().setSelectedSlot(1);swap(one);as(P1,"sanguosha:input/tick");
        check("head_conversion_confirmation_disarms","score "+P1+" sgs_cast matches 0");
        eq("head_conversion_confirmation_spends_material",cmd("execute if data entity "+A+" data.sgs.hand[{id:3}]"),-999);
        cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:test saved_conversion_hero");
        resetAction();
    }
    void continuousDialogChecks() {
        resetAction();as(P1,"sanguosha:input/context");
        cmd("scoreboard players set "+P1+" sgs_headmode 0");
        cmd("data modify entity "+A+" data.sgs.hand set value []");
        for(int id:List.of(1,2))cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+id+"}]");
        cmd("data modify entity "+C+" data.sgs.prompt set value {actor:1,source:1,target:3,prompt_kind:\"skill_select\",skill:\"rende\",selected:[],targets:[],target_objects:[],spec:{min_cards:1,max_cards:160,equipment:0,min_targets:1,max_targets:1,target:\"other\"},accept:\"sanguosha:engine/noop\",reject:\"sanguosha:engine/noop\",prompt_text:{text:\"选择赠牌\"}}");
        cmd("scoreboard players set "+C+" sgs_wait 1");cmd("scoreboard players set "+C+" sgs_need 1");
        as(P1,"sanguosha:ui/open");
        continuousClick(one,P1,101,"skill_add_first_cost");
        cardColour(one,101,0xffff55,"first_cost_yellow");
        cardColour(one,102,0xffffff,"other_cost_white");
        continuousClick(one,P1,102,"skill_add_second_cost");
        cardColour(one,101,0xffff55,"multi_cost_first_stays_yellow");
        cardColour(one,102,0xffff55,"multi_cost_second_yellow");
        continuousClick(one,P1,101,"skill_remove_first_cost");
        cardColour(one,101,0xffffff,"removed_cost_white");
        check("continuous_cost_selection_keeps_only_second_card","data entity "+C+" data.sgs.prompt{selected:[{id:2,zone:\"hand\"}]}");
        continuousClick(one,P1,14,"invalid_skill_confirm_keeps_selection_open");
        clickName(one,P1,"SGS_Test_Two",false);
        int cleared=one.observedConnection.clearedDialogs;
        clickCurrent(one,P1,14);
        eq("completed_skill_choice_closes_dialog",one.observedConnection.clearedDialogs,cleared+1);
        check("completed_skill_choice_finishes_wait","score "+C+" sgs_wait matches 0");

        for(int hero:List.of(11,42))guanxingChecks(hero);
        resetAction();
    }
    void guanxingRow(int bodyIndex,int base,List<Integer> ids,String label) {
        var row=(PlainMessage)one.lastDialog.common().body().get(bodyIndex);
        java.util.List<Integer> offered=new java.util.ArrayList<>();
        row.contents().visit((style,text)->{
            if(style.getClickEvent() instanceof ClickEvent.RunCommand click) {
                offered.add(Integer.parseInt(click.command().substring(click.command().lastIndexOf(' ')+1))%10000);
                if(!(style.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText hover) || hover.value().getString().isBlank())throw new AssertionError("Missing Guanxing card description");
                if(!(style.getFont() instanceof net.minecraft.network.chat.FontDescription.Resource font) || !font.id().toString().equals("card:sanguosha/dialog"))throw new AssertionError("Guanxing does not reuse card glyphs");
            }
            return Optional.<Boolean>empty();
        },Style.EMPTY);
        java.util.List<Integer> expected=new java.util.ArrayList<>();
        for(int slice=0;slice<8;slice++)for(int id:ids)expected.add(base+id);
        eq(label,offered.equals(expected)?1:0,1);
    }
    void guanxingClick(int code,String label) {
        int nonce=cmd("scoreboard players get "+P1+" sgs_nonce");
        String published=dialogCommand(one,"trigger sgs_ui set "+(nonce*10000+code));
        int cleared=one.observedConnection.clearedDialogs,shown=one.shown;
        command(one.createCommandSourceStack(),published);as(P1,"sanguosha:ui/receive");
        eq(label+"_no_close_packet",one.observedConnection.clearedDialogs,cleared);
        eq(label+"_same_callback_refresh",one.shown,shown+1);
    }
    void guanxingChecks(int hero) {
        String label="guanxing_hero_"+hero;
        resetAction();as(P1,"sanguosha:input/context");
        cmd("scoreboard players set "+A+" sgs_hero "+hero);
        cmd("data modify storage sanguosha:ui gx_saved_deck set from entity "+C+" data.sgs.deck");
        cmd("data modify entity "+C+" data.sgs.deck set value [{id:6},{id:7}]");
        cmd("data modify entity "+C+" data.sgs.guanxing set value {layout:2,top:[],bottom:[]}");
        for(int id:List.of(5,4,3,2,1))cmd("data modify entity "+C+" data.sgs.guanxing.top append from storage sanguosha:catalog cards[{id:"+id+"}]");
        cmd("data modify entity "+C+" data.sgs.prompt set value {actor:1,source:1,target:3,prompt_kind:\"guanxing\",skill:\"guanxing\",accept:\"sanguosha:skill/guanxing_done\",reject:\"sanguosha:skill/guanxing_done\",prompt_text:{text:\"观星\"}}");
        cmd("scoreboard players set "+C+" sgs_wait 1");cmd("scoreboard players set "+C+" sgs_need 1");
        as(P1,"sanguosha:ui/open");
        eq(label+"_only_finish_button",((net.minecraft.server.dialog.MultiActionDialog)one.lastDialog).actions().size(),1);
        var body=one.lastDialog.common().body();
        eq(label+"_instructions_are_last",((PlainMessage)body.get(body.size()-1)).contents().getString().contains("底→顶")?1:0,1);
        guanxingRow(1,1100,List.of(5,4,3,2,1),label+"_initial_top");
        guanxingRow(3,900,List.of(),label+"_initial_bottom_empty");
        guanxingClick(1102,label+"_move_two_down");guanxingClick(1104,label+"_move_four_down");
        guanxingRow(3,900,List.of(2,4),label+"_bottom_order");
        guanxingClick(902,label+"_return_two_up");
        guanxingRow(1,1100,List.of(5,3,1,2),label+"_return_appends_on_right");
        guanxingClick(1105,label+"_move_five_down");
        guanxingRow(1,1100,List.of(3,1,2),label+"_final_top");
        guanxingRow(3,900,List.of(4,5),label+"_final_bottom");
        int cleared=one.observedConnection.clearedDialogs;clickCurrent(one,P1,14);
        eq(label+"_finish_closes_dialog",one.observedConnection.clearedDialogs,cleared+1);
        int index=0;
        for(int id:List.of(2,1,3,6,7,5,4))eq(label+"_deck_"+index,cmd("data get entity "+C+" data.sgs.deck["+(index++)+"].id"),id);
        eq(label+"_card_count_preserved",cmd("data get entity "+C+" data.sgs.deck"),7);
        cmd("data modify entity "+C+" data.sgs.deck set from storage sanguosha:ui gx_saved_deck");
    }
    void spectatorDeath(int seat) {
        as(C,"sanguosha:system/context");
        cmd("data modify storage sanguosha:runtime frame merge value {actor:1,source:1,target:"+seat+"}");
        cmd("function sanguosha:queue/context with storage sanguosha:runtime frame");
        cmd("function sanguosha:death/resolve with storage sanguosha:runtime frame");
        as(C,"cardtable:session/check_table");
    }
    void spectatorChecks(GameTestHelper helper) {
        ObservedPlayer three=player(helper,"SGS_Test_Three"),four=player(helper,"SGS_Test_Four");
        String p3="@a[name=SGS_Test_Three,limit=1]",p4="@a[name=SGS_Test_Four,limit=1]";
        int table=cmd("scoreboard players get "+C+" ct_id");
        for(String selector:List.of(P1,P2,p3,p4)) {
            cmd("tag "+selector+" add ct.player");cmd("scoreboard players set "+selector+" ct_id "+table);
            for(int slot=0;slot<9;slot++)cmd("item replace entity "+selector+" hotbar."+slot+" with minecraft:air");
        }
        cmd("scoreboard players set "+p3+" ct_seat 2");cmd("scoreboard players set "+p4+" ct_seat 4");
        cmd("scoreboard players set "+C+" ct_joined 4");cmd("scoreboard players set "+C+" sgs_teams 1");
        as(C,"cardtable:game/start");
        check("spectator_fixture_starts_four_player_match","score "+C+" ct_state matches 1");
        for(int i=0;i<4;i++) {
            int seat=cmd("scoreboard players get "+C+" sgs_need");
            int hero=cmd("data get entity "+C+" data.sgs.prompt.choices[0].id");
            ObservedPlayer choosing=switch(seat){case 1->one;case 2->three;case 3->two;default->four;};
            String selecting=switch(seat){case 1->P1;case 2->p3;case 3->P2;default->p4;};
            click(choosing,selecting,700+hero);
        }
        pump(15);as(C,"sanguosha:system/context");
        spectatorDeath(3);
        check("deceased_player_becomes_observer_without_ending_match","score "+C+" sgs_state matches 2");
        check("deceased_player_is_not_required_online","score "+C+" ct_expected matches 3");
        check("deceased_player_retains_public_audience","entity @a[tag=sgs.test.p2,tag=sgs.audience]");
        check("deceased_observer_cannot_submit_actions","score "+P2+" sgs_alive matches 0");
        as(P2,"sanguosha:input/context");check("deceased_observer_action_context_is_rejected","score #input_ok sgs_ctx matches 0");
        as(P2,"sanguosha:hud/build");
        check("deceased_observer_keeps_bettertitle","entity @a[tag=sgs.test.p2,tag=sgs.hud]");
        check("deceased_observer_uses_own_bettertitle_panel","score "+P2+" fbt_panel = "+P2+" sgs_panel");
        eq("deceased_observer_has_no_hand_mirrors",cmd("execute if items entity "+P2+" hotbar.* *[minecraft:custom_data~{sanguosha:{mirror:1b}}]"),-999);
        eq("deceased_observer_has_no_backend_hand",cmd("data get entity "+T+" data.sgs.hand"),0);
        cmd("scoreboard players set "+C+" sgs_music 1");cmd("scoreboard players set "+P2+" sgs_musicttl 0");
        as(C,"sanguosha:system/context");int sounds=two.observedConnection.recordSounds;
        as(C,"sanguosha:system/slow_tick");
        eq("deceased_observer_still_receives_music",two.observedConnection.recordSounds,sounds+1);

        cmd("scoreboard players set "+p3+" ct_online 0");server.getPlayerList().remove(three);
        as(C,"cardtable:session/check_table");
        check("online_observer_does_not_mask_living_disconnect","score "+C+" ct_paused matches 1");
        three=reconnect(helper,three);
        as(p3,"cardtable:session/begin_rejoin");as(p3,"cardtable:session/reconcile_player");as(C,"cardtable:session/check_table");
        check("living_reconnect_resumes_without_observer_requirement","score "+C+" ct_paused matches 0");

        cmd("scoreboard players set "+P2+" ct_online 0");server.getPlayerList().remove(two);
        as(C,"cardtable:session/check_table");
        check("dead_disconnect_does_not_pause_match","score "+C+" ct_paused matches 0");
        cmd("scoreboard players set "+C+" sgs_clock 0");pump(1);
        check("engine_advances_while_dead_observer_is_offline","score "+C+" sgs_clock matches 1");
        two=reconnect(helper,two);
        as(P2,"cardtable:session/begin_rejoin");as(P2,"cardtable:session/reconcile_player");as(C,"cardtable:session/check_table");
        check("dead_reconnect_retains_spectator_association","entity @a[tag=sgs.test.p2,tag=sgs.player,tag=!ct.rejoining]");
        check("dead_reconnect_does_not_rejoin_living_roster","score "+C+" ct_expected matches 3");
        check("dead_reconnect_resets_music_for_fresh_client","score "+P2+" sgs_musicttl matches 0");
        sounds=two.observedConnection.recordSounds;as(C,"sanguosha:system/context");as(C,"sanguosha:system/slow_tick");
        eq("reconnected_observer_receives_music",two.observedConnection.recordSounds,sounds+1);
        check("reconnected_observer_receives_bettertitle","entity @a[tag=sgs.test.p2,tag=sgs.hud]");
        cmd("scoreboard players set "+C+" ct_expected 4");as(C,"cardtable:session/check_table");
        check("old_required_roster_is_repaired_from_living_markers","score "+C+" ct_expected matches 3");

        spectatorDeath(2);
        cmd("scoreboard players set "+p3+" ct_online 0");server.getPlayerList().remove(three);
        as(C,"cardtable:session/check_table");
        check("two_deceased_viewers_do_not_pause_living_match","score "+C+" ct_paused matches 0");
        int stopped=two.observedConnection.stoppedSounds;as(C,"sanguosha:game/abort");
        eq("ending_match_stops_online_observer_music",two.observedConnection.stoppedSounds>stopped?1:0,1);
        eq("ending_match_clears_online_observer_hud",cmd("execute if entity @a[tag=sgs.test.p2,tag=sgs.hud]"),-999);
        eq("ending_match_clears_online_observer_association",cmd("execute if entity @a[tag=sgs.test.p2,tag=sgs.player]"),-999);
        three=reconnect(helper,three);
        as(p3,"cardtable:session/begin_rejoin");as(p3,"cardtable:session/reconcile_player");
        eq("late_observer_reconnect_cleans_finished_match",cmd("execute if entity @a[name=SGS_Test_Three,tag=sgs.player]"),-999);
        eq("late_observer_reconnect_releases_finished_seat",cmd("execute if entity @a[name=SGS_Test_Three,tag=ct.player]"),-999);
    }
    void run(GameTestHelper helper) {
        try {
            server=helper.getLevel().getServer();
            cmd("function cardtable:load");
            one=player(helper,"SGS_Test_One");two=player(helper,"SGS_Test_Two");
            one.addTag("sgs.test.p1");two.addTag("sgs.test.p2");
            one.setGameMode(GameType.ADVENTURE);two.setGameMode(GameType.ADVENTURE);
            cmd("forceload add 0 0");cmd("fill -5 78 -5 5 78 5 minecraft:stone");
            cmd("tp "+P1+" 0 79 -3");cmd("tp "+P2+" 0 79 3");
            as(P1,"cardtable:admin/create_safe");
            check("public_four_seat_table_created","entity "+C);
            cmd("scoreboard players set "+C+" ct_game 24");as(C,"cardtable:game/init_selected");
            check("selecting_game_shows_lobby_cloth","entity @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=1}]");
            check("selecting_game_shows_lobby_box","entity @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=2}]");
            eq("lobby_has_only_cloth_and_box",cmd("execute if entity @e[tag=sgs.visual]"),2);
            check("four_seat_cloth_covers_three_blocks","data entity @e[tag=sgs.visual,scores={sgs_vid=1},limit=1] {transformation:{scale:[3f,3f,3f]}}");
            cmd("scoreboard players set "+C+" sgs_mode 1");cmd("scoreboard players set "+C+" sgs_teams 1");
            cmd("scoreboard players set "+C+" sgs_music 0");
            cmd("scoreboard players set "+C+" ct_joined 2");
            int table=cmd("scoreboard players get "+C+" ct_id");
            for(String p:List.of(P1,P2)) {
                cmd("tag "+p+" add ct.player");cmd("scoreboard players set "+p+" ct_id "+table);
                cmd("item replace entity "+p+" inventory.0 with minecraft:emerald 5");
                cmd("item replace entity "+p+" weapon.offhand with minecraft:torch 7");
            }
            cmd("scoreboard players set "+P1+" ct_seat 1");cmd("scoreboard players set "+P2+" ct_seat 3");
            cmd("tag "+P1+" add ct.settings_actor");as(C,"sanguosha:settings/open");
            eq("settings_window_sent_to_real_player",one.lastDialog instanceof net.minecraft.server.dialog.MultiActionDialog?1:0,1);
            int galleryNonce=cmd("scoreboard players get "+P1+" sgs_setnonce");
            openGallery(one,"settings_gallery");checkGallery(one);
            eq("gallery_keeps_setting_nonce",cmd("scoreboard players get "+P1+" sgs_setnonce"),galleryNonce);
            returnFromGallery(one,"游戏设置");
            cmd("tag "+P1+" add ct.rules_actor");as(C,"cardtable:game/open_rules");
            openGallery(one,"rules_gallery");cmd("tag "+P1+" remove ct.rules_actor");
            returnFromGallery(one,"游戏规则");as(P1,"sanguosha:gallery/back_settings");
            eq("hero_selection_defaults_to_classic",cmd("scoreboard players get "+C+" sgs_heromode"),0);
            check("settings_present_both_hero_choices","data storage sanguosha:settings dialog.body[{contents:{text:\"武将选择\\n\",extra:[{text:\" [经典随机] \",color:\"gold\",bold:1b},{text:\" [自选（所有未选武将）] \",color:\"aqua\",click_event:{action:\"run_command\"}}]}}]");
            chooseSetting("自选（所有未选武将）");
            eq("ordinary_player_can_enable_free_heroes",cmd("scoreboard players get "+C+" sgs_heromode"),1);
            chooseSetting("经典随机");
            eq("ordinary_player_can_restore_classic_heroes",cmd("scoreboard players get "+C+" sgs_heromode"),0);
            command(one.createCommandSourceStack(),"trigger ct_ui_close set 1");
            check("settings_close_accepts_non_op_trigger","score "+P1+" ct_ui_close matches 1");
            as(P1,"cardtable:dialog/close");
            eq("closing_settings_keeps_team_mode",cmd("scoreboard players get "+C+" sgs_mode"),1);
            int shownBefore=one.shown;
            as(C,"cardtable:game/start");
            check("public_start_accepts_two_player_team","score "+C+" ct_state matches 1");
            check("first_player_receives_setup_prompt","score "+C+" sgs_need matches 1");
            cmd("function sanguosha:system/tick");
            eq("first_general_window_opens_automatically",one.shown>shownBefore?1:0,1);
            eq("general_text_grid_uses_valid_notice",one.lastDialog instanceof NoticeDialog?1:0,1);
            for(int i=0;i<2;i++) {
                int seat=cmd("scoreboard players get "+C+" sgs_need");
                int hero=cmd("data get entity "+C+" data.sgs.prompt.choices[0].id");
                ObservedPlayer choosing=seat==1?one:two;
                String selecting=seat==1?P1:P2;
                cmd("function sanguosha:system/tick");
                eq("general_window_title_"+seat,choosing.lastDialog.common().title().getString().equals("三国杀 · 选择武将")?1:0,1);
                int nonce=cmd("scoreboard players get "+selecting+" sgs_nonce");
                int opened=choosing.shown;
                String publishedClick=dialogCommand(choosing,"trigger sgs_ui");
                for(int tick=0;tick<100;tick++)cmd("function sanguosha:system/tick");
                eq("idle_general_window_not_reopened_"+seat,choosing.shown,opened);
                eq("idle_general_nonce_stays_valid_"+seat,cmd("scoreboard players get "+selecting+" sgs_nonce"),nonce);
                if(i==0) {
                    command(choosing.createCommandSourceStack(),"trigger ct_ui_close set 1");as(selecting,"cardtable:dialog/close");
                    for(int tick=0;tick<10;tick++)cmd("function sanguosha:system/tick");
                    eq("closed_general_window_stays_closed",choosing.shown,opened);
                    drop(choosing,8);
                    eq("q_menu_reopens_general_window",choosing.shown,opened+1);
                    publishedClick=dialogCommand(choosing,"trigger sgs_ui");
                }
                command(choosing.createCommandSourceStack(),publishedClick);
                cmd("function sanguosha:system/tick");
            }
            pump(10);
            // Random candidates may include prepare/draw skills. Explicitly
            // decline optional abilities before asserting the normal play phase.
            for(int i=0;i<12&&cmd("scoreboard players get "+C+" sgs_phase")!=4;i++) {
                if(cmd("scoreboard players get "+C+" sgs_wait")==1) {
                    int seat=cmd("scoreboard players get "+C+" sgs_need");click(seat==1?one:two,seat==1?P1:P2,13);
                }
                pump(5);
            }
            sync();
            check("both_heroes_selected_through_real_trigger","score "+C+" sgs_setup matches 0");
            check("turn_reaches_play_phase","score "+C+" sgs_phase matches 4");
            check("real_player_hand_mirror_created","items entity "+P1+" hotbar.0 minecraft:paper[minecraft:custom_data~{sanguosha:{hand:1b}}]");
            check("ordinary_inventory_survives_start","items entity "+P1+" inventory.0 minecraft:emerald");
            int beforeInspect=one.shown;
            cmd("execute as "+P1+" at @s run function sanguosha:inspect/open {table:"+table+",seat:3,slot:0}");
            eq("other_general_readonly_window_opens",one.shown,beforeInspect+1);
            eq("readonly_inspection_uses_notice",one.lastDialog instanceof NoticeDialog?1:0,1);
            check("inspection_uses_image_font","data storage sanguosha:ui dialog.body[{type:\"minecraft:plain_message\",contents:{extra:[{font:\"card:sanguosha/inspect\"}]}}]");
            eq("other_hero_skills_share_image_content",one.lastDialog.common().body().size(),1);
            cmd("data modify storage sanguosha:test saved_hero set from entity "+A+" data.sgs.hero");
            cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:catalog heroes[{key:\"guanyu\"}]");
            cmd("execute as "+P1+" at @s run function sanguosha:inspect/open {table:"+table+",seat:1,slot:0}");
            eq("own_hero_skills_share_image_content",one.lastDialog.common().body().size(),1);
            PlainMessage heroBody=(PlainMessage)one.lastDialog.common().body().getFirst();
            String heroText=heroBody.contents().getString();
            eq("own_hero_inspection_names_kingdom",heroText.contains("阵营：蜀势力")?1:0,1);
            eq("skill_follows_intro_in_same_content",heroText.indexOf("【武圣】")>heroText.indexOf("下方列出全部技能")?1:0,1);
            Style ownSkill=dialogSegmentStyle(one,"【武圣】");
            eq("own_inline_skill_retains_click",ownSkill.getClickEvent() instanceof ClickEvent.RunCommand?1:0,1);
            command(one.createCommandSourceStack(),dialogCommand(one,"【武圣】"));
            as(P1,"sanguosha:ui/receive");
            check("inline_skill_click_activates_conversion","score "+P1+" sgs_cast matches 1");
            cmd("scoreboard players set "+P1+" sgs_cast 0");
            cmd("execute as "+P2+" at @s run function sanguosha:inspect/open {table:"+table+",seat:1,slot:0}");
            eq("other_inline_active_skill_is_readonly",dialogSegmentStyle(two,"【武圣】").getClickEvent()==null?1:0,1);
            eq("other_hero_inspection_names_kingdom",((PlainMessage)two.lastDialog.common().body().getFirst()).contents().getString().contains("阵营：蜀势力")?1:0,1);
            cmd("data modify entity "+A+" data.sgs.hero set from storage sanguosha:test saved_hero");
            cmd("data modify storage sanguosha:ui dialog.body set value []");
            cmd("function sanguosha:inspect/images/cards/iron_chain");
            as(P1,"sanguosha:ui/show with storage sanguosha:ui dialog");
            Style chainTerm=dialogSegmentStyle(one,"横置");
            eq("inspect_chain_term_has_requested_hover",chainTerm.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText hint&&hint.value().getString().equals("目标角色进入连环状态，武将牌横向摆")?1:0,1);
            check("tabletop_cards_compensate_renderer_rotation","data entity @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=20},limit=1] {transformation:{right_rotation:[0f,1f,0f,0f]}}");
            emptySeat(table,2,"four_seat_empty");emptySeat(table,4,"four_seat_empty");
            poseParticipant(table,2);poseParticipant(table,4);
            as(C,"sanguosha:system/context");as(C,"sanguosha:visual/refresh");
            tabletopOrientation(helper,4,"four_seat_pose");
            chainPoseChecks(helper,4);
            UUID originalCard=tabletop(helper,2).getUUID();
            cmd("data merge entity @e[tag=sgs.pose_test,limit=1] {Rotation:[-90f,0f],transformation:{left_rotation:[-0.7071068f,0f,0f,0.7071068f],right_rotation:[0f,0f,0f,1f]}}");
            as(C,"sanguosha:system/context");as(C,"sanguosha:visual/refresh");
            eq("existing_card_pose_is_updated_in_place",tabletop(helper,2).getUUID().equals(originalCard)?1:0,1);
            tabletopOrientation(helper,4,"repaired_existing_pose");
            as(C,"sanguosha:visual/clear");cmd("scoreboard players set "+C+" ct_capacity 8");
            for(int seat=5;seat<=8;seat++)poseParticipant(table,seat);
            as(C,"sanguosha:system/context");as(C,"sanguosha:visual/refresh");
            tabletopOrientation(helper,8,"eight_seat_pose");
            chainPoseChecks(helper,8);
            // Preserve old populated visuals while removing participants, as
            // in a world upgraded from the previous unconditional layout.
            cmd("kill @e[tag=sgs.pose_fixture]");
            cmd("summon minecraft:interaction 0 79 0 {Tags:[\"sgs.visual\",\"sgs.foreign_hit\"]}");
            cmd("scoreboard players set @e[tag=sgs.foreign_hit,limit=1] ct_id "+(table+100));
            cmd("scoreboard players set @e[tag=sgs.foreign_hit,limit=1] sgs_vid 40");
            as(C,"sanguosha:system/context");as(C,"sanguosha:visual/refresh");
            for(int seat:List.of(2,4,5,6,7,8))emptySeat(table,seat,"eight_seat_legacy_cleanup");
            check("empty_seat_cleanup_preserves_other_table","entity @e[tag=sgs.foreign_hit]");
            cmd("kill @e[tag=sgs.foreign_hit]");
            as(C,"sanguosha:visual/clear");cmd("scoreboard players set "+C+" ct_capacity 4");as(C,"sanguosha:visual/refresh");
            emptySeat(table,2,"four_seat_after_refresh");emptySeat(table,4,"four_seat_after_refresh");
            cmd("tag @e[tag=sgs.pose_test] remove sgs.pose_test");
            as(P1,"sanguosha:hud/build");
            cmd("data modify storage fimel_title:io panel_buffer set value []");
            as(T,"sanguosha:hud/row");
            check("opponent_hud_is_right_aligned","data storage sanguosha:hud anchor{origin:\"up-right\",align:\"right\",x:-8}");
            cmd("data modify storage sanguosha:test right_hud set from storage fimel_title:io panel_buffer");
            cmd("data modify storage sanguosha:test head set from storage fimel_title:io panel_buffer[5][0].extra[0].extra[-1]");
            cmd("data modify storage sanguosha:test name set from storage fimel_title:io panel_buffer[5][0].extra[0].extra[-3]");
            check("right_header_places_head_at_right_edge","data storage sanguosha:test head{object:\"player\"}");
            check("right_header_keeps_name_reading_order","data storage sanguosha:test name{text:\"SGS_Test_Two\"}");
            eq("right_alignment_copy_does_not_draw_duplicate_head",cmd("execute if data storage fimel_title:io panel_buffer[3][0].extra[0].extra[{object:\"player\"}]"),-999);
            hudPresentationChecks();
            eq("ordinary_item_count_survives_start",one.getInventory().getItem(9).getCount(),5);
            cmd("data modify entity "+A+" data.sgs.hand set value []");
            for(int i=0;i<40;i++)cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards["+i+"]");
            sync();
            eq("backend_keeps_forty_cards",cmd("data get entity "+A+" data.sgs.hand"),40);
            check("overflow_keeps_eighth_card_in_hotbar","items entity "+P1+" hotbar.7 minecraft:paper[minecraft:custom_data~{sanguosha:{hand:1b,id:8}}]");
            check("overflow_menu_uses_ninth_slot","items entity "+P1+" hotbar.8 minecraft:paper[minecraft:custom_data~{sanguosha:{menu:1b}}]");
            cmd("data modify storage fimel_title:io panel_buffer set value []");
            as(P1,"sanguosha:hud/overflow");
            check("overflow_bottom_row_is_lowered_over_xp_bar","data storage fimel_title:io panel_buffer[{text:\"\u2420\",font:\"title:y_displace\"}]");
            check("overflow_second_row_stacks_above_actionbar","data storage fimel_title:io panel_buffer[{text:\"\u2528\",font:\"title:y_displace\"}]");
            ItemStack stable=one.getInventory().getItem(0),stableMenu=one.getInventory().getItem(8);
            sync();
            eq("idle_sync_keeps_same_hand_stack",one.getInventory().getItem(0)==stable?1:0,1);
            eq("idle_sync_keeps_same_menu_stack",one.getInventory().getItem(8)==stableMenu?1:0,1);
            one.getInventory().setItem(12,one.getInventory().getItem(0));one.getInventory().setItem(0,ItemStack.EMPTY);sync();
            eq("misplaced_mirror_is_removed",one.getInventory().getItem(12).isEmpty()?1:0,1);
            check("misplaced_mirror_is_restored_to_hotbar","items entity "+P1+" hotbar.0 minecraft:paper[minecraft:custom_data~{sanguosha:{id:1}}]");
            one.getInventory().setItem(0,new ItemStack(net.minecraft.world.item.Items.DIAMOND,2));sync();
            eq("sync_preserves_ordinary_hotbar_item",one.getInventory().getItem(0).getCount(),2);
            check("sync_keeps_ordinary_hotbar_type","items entity "+P1+" hotbar.0 minecraft:diamond");
            one.getInventory().setItem(0,ItemStack.EMPTY);sync();
            click(one,P1,140);
            check("overflow_window_selects_card_beyond_hotbar","score "+P1+" sgs_selected matches 40");
            continuousClick(one,P1,140,"repeat_hand_selection");
            clickName(one,P1,"SGS_Test_Two",false);
            check("avatar_name_group_is_selected_yellow","data storage sanguosha:ui dialog.body[{contents:{color:\"yellow\",extra:[{object:\"player\"}]}}]");
            check("avatar_selection_tracks_dialog_target","score "+P1+" sgs_pick matches 3");
            clickName(one,P1,"SGS_Test_Two",true);
            check("avatar_second_click_clears_selection","score "+P1+" sgs_pick matches 0");
            // Captured display names may contain colored team prefixes and
            // chat actions on descendants as well as on the root component.
            cmd("data modify entity "+T+" data.sgs.name set value {text:\"\",extra:[{text:\"SGS_Test_Two\",color:\"aqua\",click_event:{action:\"suggest_command\",command:\"/tell SGS_Test_Two \"}}]}");
            as(P1,"sanguosha:ui/open");clickName(one,P1,"SGS_Test_Two",false);
            eq("nested_target_name_turns_yellow",dialogSegmentStyle(one,"SGS_Test_Two").getColor().getValue(),0xffff55);
            clickName(one,P1,"SGS_Test_Two",true);
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:24}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            sync();click(one,P1,124);clickName(one,P1,"SGS_Test_Two",false);
            // Simulate the controller scanning an unrelated direction between
            // the name click and the actual use-button callback.
            cmd("scoreboard players set "+P1+" sgs_aim 0");click(one,P1,10);pump(8);
            check("rendered_name_choice_can_play_targeted_card","data entity "+C+" data.sgs.prompt{prompt_kind:\"zone\",target:3}");
            check("name_target_play_spends_selected_card","data entity "+A+" data.sgs{hand:[]}");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            sync();drop(one,0);pump(5);
            check("real_q_drop_commits_slash","data entity "+A+" data.sgs{hand:[]}");
            check("slash_waits_for_other_player","data entity "+C+" data.sgs.prompt{prompt_kind:\"jink\",actor:3}");
            sync();drop(two,0);pump(8);
            check("other_player_q_jink_prevents_damage","score "+T+" sgs_hp matches 4");
            check("jink_finishes_response","score "+C+" sgs_wait matches 0");
            resetAction();
            cmd("tp "+P1+" 12 79 9 0 0");cmd("tp "+P2+" 12 79 15");
            cmd("execute as "+C+" run tp @s 12 79 12");
            as(C,"sanguosha:visual/clear");as(C,"sanguosha:system/context");as(C,"sanguosha:visual/refresh");
            aimAt(tabletop(helper,3).position());
            check("crosshair_selects_tabletop_hero","score "+P1+" sgs_aim matches 3");
            check("crosshair_target_glows","entity @a[tag=sgs.test.p2,tag=sgs.aim_preview]");
            eq("target_has_actual_glowing_effect",two.hasEffect(net.minecraft.world.effect.MobEffects.GLOWING)?1:0,1);
            check("aimed_hero_card_has_yellow_outline","data entity @e[type=minecraft:item_display,tag=sgs.aim_card,scores={sgs_vid=60},limit=1] {Glowing:1b,glow_color_override:16777045}");
            aimAt(two.getEyePosition());
            check("crosshair_selects_player_head","score "+P1+" sgs_aim matches 3");
            eq("player_aim_keeps_hero_outline",tabletop(helper,3).isCurrentlyGlowing()?1:0,1);
            aimAt(two.getEyePosition().add(0,-.8,0));
            check("crosshair_selects_player_torso","score "+P1+" sgs_aim matches 3");
            eq("player_aim_keeps_glowing_effect",two.hasEffect(net.minecraft.world.effect.MobEffects.GLOWING)?1:0,1);
            cmd("scoreboard players set "+T+" sgs_alive 0");aimAt(two.getEyePosition());
            check("dead_player_body_cannot_be_selected","score "+P1+" sgs_aim matches 0");
            cmd("scoreboard players set "+T+" sgs_alive 1");
            cmd("scoreboard players set "+P2+" sgs_table 999");aimAt(two.getEyePosition());
            check("other_table_player_body_cannot_be_selected","score "+P1+" sgs_aim matches 0");
            cmd("scoreboard players operation "+P2+" sgs_table = "+P1+" sgs_table");
            cmd("scoreboard players set "+P2+" sgs_seat 0");aimAt(two.getEyePosition());
            check("spectator_body_cannot_be_selected","score "+P1+" sgs_aim matches 0");
            cmd("scoreboard players set "+P2+" sgs_seat 3");
            cmd("tp "+P2+" 12 79 22");aimAt(two.getEyePosition());
            check("distant_player_body_cannot_be_selected","score "+P1+" sgs_aim matches 0");
            cmd("tp "+P2+" 12 79 15");
            aimAt(two.getEyePosition().add(2,0,0));
            eq("moving_away_clears_card_outline",tabletop(helper,3).isCurrentlyGlowing()?1:0,0);
            // Keep the player away: a role-card miss may now legitimately
            // continue along the ray and hit its owner's body behind it.
            cmd("tp "+P2+" -4 79 -4");
            aimAt(tabletop(helper,3).position().add(-.30,0,0));
            check("aiming_at_role_card_does_not_select_hero","score "+P1+" sgs_aim matches 0");
            // The tabletop route also works when the body is elsewhere.
            aimAt(tabletop(helper,3).position().add(.075,0,.10));
            check("hero_card_corner_selects_absent_player_body","score "+P1+" sgs_aim matches 3");
            cmd("tp "+P1+" 12.3 80 12.60");aimAt(tabletop(helper,3).position());
            check("steep_downward_card_aim_is_not_cleared","score "+P1+" sgs_aim matches 3");
            // Test the caster's seated eye height, not the target's body.
            cmd("summon minecraft:armor_stand 12 79 9 {Tags:[\"sgs.test.seated\"],Invisible:1b,Marker:1b,NoGravity:1b}");
            cmd("ride "+P1+" mount @e[tag=sgs.test.seated,limit=1]");
            aimAt(tabletop(helper,3).position());check("seated_caster_selects_hero_card","score "+P1+" sgs_aim matches 3");
            cmd("tp "+P2+" 12 79 15");aimAt(two.getEyePosition());
            check("seated_caster_selects_player_body","score "+P1+" sgs_aim matches 3");
            cmd("tp "+P2+" -4 79 -4");
            cmd("ride "+P1+" dismount");cmd("kill @e[tag=sgs.test.seated]");cmd("tp "+P1+" 12 79 9");
            as(C,"sanguosha:visual/clear");cmd("scoreboard players set "+C+" ct_capacity 8");as(C,"sanguosha:visual/refresh");
            aimAt(tabletop(helper,3).position().add(.12,0,.07));
            check("eight_seat_rotated_hero_card_corner_selects","score "+P1+" sgs_aim matches 3");
            aimAt(tabletop(helper,3).position().add(0,0,.20));
            check("eight_seat_outside_short_edge_does_not_select","score "+P1+" sgs_aim matches 0");
            cmd("scoreboard players set "+T+" sgs_alive 0");aimAt(tabletop(helper,3).position());
            check("dead_hero_card_cannot_be_selected","score "+P1+" sgs_aim matches 0");cmd("scoreboard players set "+T+" sgs_alive 1");
            as(C,"sanguosha:visual/clear");cmd("scoreboard players set "+C+" ct_capacity 4");as(C,"sanguosha:visual/refresh");
            aimAt(tabletop(helper,3).position());
            cmd("tp "+P1+" 12 79 9 0 90");as(C,"sanguosha:targeting/tick");
            check("looking_down_clears_target","score "+P1+" sgs_aim matches 0");
            eq("looking_down_clears_glowing_effect",two.hasEffect(net.minecraft.world.effect.MobEffects.GLOWING)?1:0,0);
            resetAction();cmd("scoreboard players set "+P1+" sgs_aim 0");cmd("scoreboard players set "+P1+" sgs_aimttl 0");
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:24}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            aimAt(tabletop(helper,3).position());sync();drop(one,0);pump(8);
            check("crosshair_q_use_reaches_target_zone_choice","data entity "+C+" data.sgs.prompt{prompt_kind:\"zone\",target:3}");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:24}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            cmd("tp "+P2+" 12 79 15");aimAt(two.getEyePosition());sync();drop(one,0);pump(8);
            check("player_body_q_use_reaches_target_zone_choice","data entity "+C+" data.sgs.prompt{prompt_kind:\"zone\",target:3}");
            as(C,"sanguosha:visual/clear");
            cmd("execute as "+C+" run tp @s 0 79 -3");
            as(C,"sanguosha:visual/refresh");cmd("tp "+P1+" 0 79 -3 0 0");cmd("tp "+P2+" 0 79 3");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            sync();drop(one,0);pump(5);
            check("dialog_jink_test_enters_real_response","data entity "+C+" data.sgs.prompt{prompt_kind:\"jink\",actor:3}");
            int cleared=two.observedConnection.clearedDialogs;
            int shownBeforeResponse=two.shown;
            click(two,P2,103);pump(8);
            eq("dialog_response_sends_close_packet",two.observedConnection.clearedDialogs>cleared?1:0,1);
            check("dialog_response_finishes_wait","score "+C+" sgs_wait matches 0");
            check("dialog_response_prevents_damage","score "+T+" sgs_hp matches 4");
            eq("completed_response_window_is_not_reopened",two.shown,shownBeforeResponse+1);
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");sync();
            int noResponseShown=two.shown,oldSubtitles=two.observedConnection.subtitles,oldParticles=two.observedConnection.particles;
            drop(one,0);
            for(int tick=0;tick<8&&cmd("execute if data entity "+C+" data.sgs.prompt{prompt_kind:\"jink\"}")<1;tick++)pump(1);
            as(P2,"sanguosha:input/tick");
            check("empty_jink_starts_one_second_delay","data entity "+C+" data.sgs.prompt{auto_pass_ticks:20}");
            check("empty_jink_does_not_damage_immediately","score "+T+" sgs_hp matches 4");
            pump(5);cmd("scoreboard players set "+C+" ct_paused 1");pump(30);
            check("response_delay_freezes_when_table_paused","data entity "+C+" data.sgs.prompt{auto_pass_ticks:15}");
            cmd("scoreboard players set "+C+" ct_paused 0");as(C,"sanguosha:system/restore");
            check("response_delay_survives_reload_restore","data entity "+C+" data.sgs.prompt{auto_pass_ticks:15}");
            pump(1);as(P2,"sanguosha:input/tick");
            eq("rechecking_prompt_does_not_restart_delay",cmd("data get entity "+C+" data.sgs.prompt.auto_pass_ticks"),14);
            pump(13);
            check("empty_jink_waits_for_all_twenty_ticks","score "+T+" sgs_hp matches 4");
            check("empty_jink_keeps_response_until_last_tick","data entity "+C+" data.sgs.prompt{auto_pass_ticks:1}");
            pump(1);
            eq("no_response_card_does_not_open_dialog",two.shown,noResponseShown);
            check("no_response_card_applies_damage","score "+T+" sgs_hp matches 3");
            eq("victim_receives_subtitle",two.observedConnection.subtitles>oldSubtitles?1:0,1);
            eq("victim_receives_hit_particles",two.observedConnection.particles>oldParticles?1:0,1);
            Component slashChat=chat(one,"使用了 杀");
            hover("played_card_has_explanation_hover",slashChat,"杀","攻击范围");
            eq("red_suit_chat_is_red",segment(slashChat,"♥").getColor().getValue(),0xff5555);
            Component responseChat=chat(one,"打出 闪");
            hover("response_card_has_explanation_hover",responseChat,"闪","抵消");
            as(P1,"sanguosha:input/context");cmd("function sanguosha:feedback/skill {key:\"wusheng\"}");
            hover("skill_chat_has_description_hover",chat(one,"发动 【武圣】"),"武圣","红色");
            for(String kind:List.of("slash","duel","collateral_slash","blade_slash")) {
                resetAction();cmd("data modify entity "+T+" data.sgs.hand set value []");
                cmd("data modify storage sanguosha:runtime prompt set value {actor:3,source:1,target:3,need:1,suspended:0,ignore_armor:0,prompt_kind:\""+kind+"\",accept:\"sanguosha:engine/noop\",reject:\"sanguosha:engine/noop\",prompt_text:{text:\"响应测试\"}}");
                as(C,"sanguosha:system/context");cmd("function sanguosha:prompt/open");
                int noSlashShown=two.shown;as(P2,"sanguosha:input/tick");
                check(kind+"_without_response_waits_one_second","data entity "+C+" data.sgs.prompt{auto_pass_ticks:20}");
                pump(19);check(kind+"_still_waiting_at_nineteen_ticks","score "+C+" sgs_wait matches 1");
                pump(1);check(kind+"_passes_at_twenty_ticks","score "+C+" sgs_wait matches 0");
                eq(kind+"_delay_cannot_leak_into_followup_prompt",cmd("execute if data storage sanguosha:runtime frame.auto_pass_ticks"),-999);
                eq(kind+"_empty_response_opens_no_dialog",two.shown,noSlashShown);
            }
            resetAction();cmd("scoreboard players set "+T+" sgs_hero 12");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
            cmd("data modify storage sanguosha:runtime prompt set value {actor:3,source:1,target:3,need:1,suspended:0,ignore_armor:0,prompt_kind:\"slash\",accept:\"sanguosha:engine/noop\",reject:\"sanguosha:engine/noop\",prompt_text:{text:\"龙胆测试\"}}");
            as(C,"sanguosha:system/context");cmd("function sanguosha:prompt/open");int conversionShown=two.shown;as(P2,"sanguosha:input/tick");
            eq("longdan_without_printed_slash_opens_response_immediately",two.shown,conversionShown+1);
            eq("legal_conversion_has_no_auto_pass_timer",cmd("execute if data entity "+C+" data.sgs.prompt.auto_pass_ticks"),-999);
            for(int kind:List.of(8,9)) {
                resetAction();cmd("data modify entity "+A+" data.sgs.hand set value []");
                cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+(kind==9?32:24)+"}]");
                cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");
                cmd("data modify entity "+T+" data.sgs.equipment.weapon set from storage sanguosha:catalog cards[{id:35}]");
                sync();drop(one,0);pump(8);as(P1,"sanguosha:ui/open");
                String equipmentClick=null;
                for(var body:one.lastDialog.common().body())if(body instanceof PlainMessage message) {
                    var choice=message.contents().visit((style,text)-> {
                        if(style.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText hover && hover.value().getString().contains("青龙偃月刀") && style.getClickEvent() instanceof ClickEvent.RunCommand run)return Optional.of(run.command());
                        return Optional.<String>empty();
                    },Style.EMPTY);
                    if(choice.isPresent())equipmentClick=choice.get();
                }
                eq("public_equipment_face_has_click_and_hover_"+kind,equipmentClick!=null?1:0,1);
                command(one.createCommandSourceStack(),equipmentClick);as(P1,"sanguosha:ui/receive");pump(8);
                eq("public_equipment_selection_removes_exact_weapon_"+kind,cmd("execute if data entity "+T+" data.sgs.equipment.weapon"),-999);
                check("public_equipment_selection_keeps_hidden_hand_"+kind,"data entity "+T+" data.sgs.hand[{id:3}]");
                check("public_equipment_selection_applies_correct_effect_"+kind,kind==9?"data entity "+A+" data.sgs.hand[{id:35}]":"data entity "+C+" data.sgs.discard[{id:35}]");
            }
            int[][] delayedCards={{12,19},{28,21},{125,20},{53,19}};
            for(int kind:List.of(8,9))for(int[] delayed:delayedCards) {
                int id=delayed[0],effectiveKind=delayed[1];
                String label=effectiveKind==19?"乐不思蜀":effectiveKind==20?"兵粮寸断":"闪电";
                String caseName=kind+"_"+id;
                resetAction();cmd("data modify entity "+A+" data.sgs.hand set value []");
                cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+(kind==9?32:24)+"}]");
                cmd("data modify entity "+T+" data.sgs.hand set value []");
                cmd("data modify entity "+T+" data.sgs.judges set value []");
                cmd("data modify entity "+T+" data.sgs.judges append from storage sanguosha:catalog cards[{id:"+id+"}]");
                cmd("data modify entity "+T+" data.sgs.judges[0].as_kind set value "+effectiveKind);
                cmd("data modify entity "+T+" data.sgs.judges[0].as_key set value \""+(effectiveKind==19?"indulgence":effectiveKind==20?"supply_shortage":"lightning")+"\"");
                sync();drop(one,0);pump(8);as(P1,"sanguosha:ui/open");
                String judgeClick=null;boolean hasFace=false;
                for(var body:one.lastDialog.common().body())if(body instanceof PlainMessage message) {
                    var choice=message.contents().visit((style,text)-> {
                        if(style.getHoverEvent() instanceof net.minecraft.network.chat.HoverEvent.ShowText hover && hover.value().getString().contains(label) && style.getClickEvent() instanceof ClickEvent.RunCommand run)return Optional.of(run.command());
                        return Optional.<String>empty();
                    },Style.EMPTY);
                    if(choice.isPresent()) {
                        judgeClick=choice.get();
                        hasFace=message.contents().visit((style,text)->style.getFont() instanceof net.minecraft.network.chat.FontDescription.Resource r&&r.id().toString().equals("card:sanguosha/dialog")?Optional.of(true):Optional.empty(),Style.EMPTY).orElse(false);
                    }
                }
                eq("judge_only_target_shows_face_and_usable_hover_"+caseName,judgeClick!=null&&hasFace?1:0,1);
                command(one.createCommandSourceStack(),judgeClick);as(P1,"sanguosha:ui/receive");pump(8);
                check("judge_selection_removes_exact_delayed_card_"+caseName,"data entity "+T+" data.sgs{judges:[]}");
                check("judge_selection_applies_correct_card_destination_"+caseName,kind==9?"data entity "+A+" data.sgs.hand[{id:"+id+"}]":"data entity "+C+" data.sgs.discard[{id:"+id+"}]");
                if(kind==9)eq("snatched_judge_loses_delayed_identity_"+id,cmd("execute if data entity "+A+" data.sgs.hand[{id:"+id+"}].as_kind"),-999);
            }
            cmd("data modify entity "+T+" data.sgs.judges set value []");
            resetAction();cmd("data modify storage sanguosha:test saved_judgment_deck set from entity "+C+" data.sgs.deck");
            String[][] reasons={{"indulgence","乐不思蜀"},{"supply_shortage","兵粮寸断"},{"lightning","闪电"},{"eight_diagram","八卦阵"},{"tieji","铁骑"},{"ganglie","刚烈"},{"luoshen","洛神"}};
            for(String[] reason:reasons) {
                cmd("data modify entity "+C+" data.sgs.deck set value []");cmd("data modify entity "+C+" data.sgs.deck append from storage sanguosha:catalog cards[{id:3}]");
                cmd("data modify storage sanguosha:runtime frame set value {actor:3,source:1,target:3,reason:\""+reason[0]+"\",continuation:\"sanguosha:engine/noop\"}");
                as(C,"sanguosha:system/context");cmd("function sanguosha:queue/context with storage sanguosha:runtime frame");cmd("function sanguosha:judge/start");
                Component began=chat(one,"开始判定。");
                eq("judgment_start_names_owner_and_reason_"+reason[0],began.getString().contains("SGS_Test_Two")&&began.getString().contains(reason[1])?1:0,1);
                cmd("data modify entity "+C+" data.sgs.judgment set from storage sanguosha:catalog cards[{id:19}]");
                pump(1);Component judged=chat(one,"判定结果：");
                eq("judgment_result_keeps_owner_and_reason_"+reason[0],judged.getString().contains("SGS_Test_Two")&&judged.getString().contains(reason[1])?1:0,1);
                hover("judgment_final_replaced_card_has_hover_"+reason[0],judged,"杀","攻击范围");
                eq("judgment_final_card_suit_is_red_"+reason[0],segment(judged,"♥").getColor().getValue(),0xff5555);
            }
            cmd("data modify entity "+C+" data.sgs.deck set from storage sanguosha:test saved_judgment_deck");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");sync();one.getInventory().setSelectedSlot(8);
            ItemStack savedOffhand=one.getOffhandItem().copy();
            one.setItemInHand(InteractionHand.OFF_HAND,new ItemStack(net.minecraft.world.item.Items.DIAMOND));
            check("empty_hand_keeps_window_item","items entity "+P1+" hotbar.8 minecraft:paper[minecraft:custom_data~{sanguosha:{menu:1b}}]");
            swap(one);as(P1,"sanguosha:input/tick");
            check("f_with_empty_hand_menu_ends_play","data entity "+C+" data.sgs.queue[{fn:\"sanguosha:turn/discard\",actor:1}]");
            eq("empty_hand_f_preserves_ordinary_offhand",one.getOffhandItem().is(net.minecraft.world.item.Items.DIAMOND)?1:0,1);
            one.setItemInHand(InteractionHand.OFF_HAND,savedOffhand);
            for(int match=0;match<3;match++) {
                resetAction();
                cmd("data modify entity "+A+" data.sgs.hand set value []");
                cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:110}]");
                int cost=match==0?39:19;
                cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+cost+"}]");
                cmd("data modify entity "+T+" data.sgs.hand set value []");
                cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:3}]");sync();
                drop(one,0);pump(8);
                check("fire_reveal_prompt_"+match,"data entity "+C+" data.sgs.prompt{prompt_kind:\"fire_show\",actor:3}");
                int beforeCost=one.shown;click(two,P2,103);
                if(match==0) {
                    check("fire_without_matching_suit_never_waits","score "+C+" sgs_wait matches 0");
                    as(P1,"sanguosha:input/tick");
                    eq("fire_without_matching_suit_does_not_open_dialog",one.shown,beforeCost);
                    eq("fire_without_matching_suit_preserves_health",cmd("scoreboard players get "+T+" sgs_hp"),4);
                    check("fire_wrong_suit_is_preserved","data entity "+A+" data.sgs.hand[{id:39}]");
                } else {
                    check("fire_matching_suit_opens_cost_"+match,"data entity "+C+" data.sgs.prompt{prompt_kind:\"fire_cost\",actor:1,suit:1}");
                    click(one,P1,119);
                    check("fire_selection_keeps_cost_card_"+match,"data entity "+A+" data.sgs.hand[{id:19}]");
                    check("fire_selection_does_not_hit_before_confirm_"+match,"score "+T+" sgs_hp matches 4");
                    eq("fire_cost_selected_"+match,cmd("scoreboard players get "+P1+" sgs_selected"),19);
                    click(one,P1,match==1?10:13);pump(8);
                    eq("fire_cost_confirm_or_decline_health_"+match,cmd("scoreboard players get "+T+" sgs_hp"),match==1?3:4);
                    eq("fire_cost_confirm_or_decline_card_"+match,cmd("execute if data entity "+A+" data.sgs.hand[{id:19}]"),match==1?-999:1);
                    check("fire_cost_choice_finishes_"+match,"score "+C+" sgs_wait matches 0");
                }
                check("fire_revealed_card_stays_in_target_hand_"+match,"data entity "+T+" data.sgs.hand[{id:3}]");
            }
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");
            for(int id:List.of(31,48))cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+id+"}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");
            for(int id:List.of(102,3))cmd("data modify entity "+T+" data.sgs.hand append from storage sanguosha:catalog cards[{id:"+id+"}]");sync();drop(one,0);pump(8);
            check("nullification_prompt_has_current_trick_target","data entity "+C+" data.sgs.prompt{prompt_kind:\"nullification\",actor:1,target:3,kind:8}");
            as(P1,"sanguosha:ui/open");
            String nullText=one.lastDialog.common().body().stream().filter(body->body instanceof PlainMessage).map(body->((PlainMessage)body).contents().getString()).reduce("",String::concat);
            eq("nullification_window_names_card_source_and_victim",nullText.contains("过河拆桥")&&nullText.contains("SGS_Test_One")&&nullText.contains("SGS_Test_Two")?1:0,1);
            eq("black_suit_chat_is_dark_gray",segment(chat(one,"使用了 过河拆桥"),"♠").getColor().getValue(),0x555555);
            click(one,P1,148);pump(8);
            check("counter_nullification_preserves_original_event","data entity "+C+" data.sgs.prompt{prompt_kind:\"nullification\",actor:3,target:3,kind:8,cancelled:1}");
            as(P2,"sanguosha:ui/open");
            String counterText=two.lastDialog.common().body().stream().filter(body->body instanceof PlainMessage).map(body->((PlainMessage)body).contents().getString()).reduce("",String::concat);
            eq("counter_nullification_explains_restore_and_previous_user",counterText.contains("原效果恢复")&&counterText.contains("上一张无懈可击由SGS_Test_One")?1:0,1);
            click(two,P2,202);pump(8);
            check("counter_nullification_restores_trick","data entity "+C+" data.sgs.prompt{prompt_kind:\"zone\",target:3}");
            eq("trick_result_chat_names_correct_victim",chat(one,"恢复生效").getString().contains("SGS_Test_Two")?1:0,1);
            resetAction();
            cmd("data modify entity "+C+" data.sgs.processing append from storage sanguosha:catalog cards[{id:28}]");
            cmd("data modify storage sanguosha:runtime frame set value {actor:1,source:0,target:1,card:28,kind:21}");
            cmd("function sanguosha:queue/context with storage sanguosha:runtime frame");
            cmd("function sanguosha:judge/pass_lightning with storage sanguosha:runtime frame");
            check("lightning_moves_to_next_player","data entity "+T+" data.sgs.judges[{id:28,as_key:\"lightning\"}]");
            Component lightningChat=chat(one,"转移至");
            eq("lightning_transfer_chat_names_both_players",lightningChat.getString().contains("SGS_Test_One")&&lightningChat.getString().contains("SGS_Test_Two")?1:0,1);
            hover("lightning_transfer_keeps_card_hover",lightningChat,"闪电","黑桃2至9");
            cmd("data modify entity "+T+" data.sgs.judges set value []");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("data modify entity "+T+" data.sgs.equipment.armor set from storage sanguosha:catalog cards[{id:30}]");sync();
            int armorShown=two.shown;drop(one,0);pump(5);cmd("function sanguosha:system/tick");
            eq("eight_diagram_without_hand_opens_response",two.shown,armorShown+1);
            check("armor_response_keeps_wait","data entity "+C+" data.sgs.prompt{prompt_kind:\"jink\"}");
            resetAction();
            cmd("data modify entity "+A+" data.sgs.hand set value []");
            for(int i=0;i<9;i++)cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards["+i+"]");
            cmd("scoreboard players set "+A+" sgs_hp 4");cmd("scoreboard players set "+C+" sgs_phase 5");sync();
            check("nine_card_discard_phase_keeps_menu","items entity "+P1+" hotbar.8 minecraft:paper[minecraft:custom_data~{sanguosha:{menu:1b}}]");
            click(one,P1,109);continuousClick(one,P1,11,"discard_and_continue");pump(3);
            eq("dialog_discards_ninth_backend_card",cmd("data get entity "+A+" data.sgs.hand"),8);
            eq("dialog_discard_removes_selected_card",cmd("execute if data entity "+A+" data.sgs.hand[{id:9}]"),-999);
            cmd("data modify storage sanguosha:test saved_deck set from entity "+C+" data.sgs.deck");
            for(int mode=0;mode<2;mode++)for(int count=0;count<=2;count++) {
                String caseName="chain_mode"+mode+"_targets"+count;
                resetAction();cmd("scoreboard players set "+C+" sgs_aimmode "+mode);
                cmd("scoreboard players set "+P1+" sgs_headmode 0");cmd("scoreboard players set "+P1+" sgs_pick 0");
                for(String part:List.of(A,T)) {
                    cmd("scoreboard players set "+part+" sgs_chain 0");cmd("data modify entity "+part+" data.sgs.hand set value []");
                }
                cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:131}]");
                cmd("data modify entity "+C+" data.sgs.deck set value []");cmd("data modify entity "+C+" data.sgs.deck append from storage sanguosha:catalog cards[{id:3}]");
                // An existing aim must not auto-select a target or auto-recast.
                cmd("scoreboard players set "+P1+" sgs_aim 3");sync();int chainShown=one.shown;drop(one,0);
                check(caseName+"_opens_choice_before_spending","data entity "+C+" data.sgs.prompt{skill:\"iron_chain\",prompt_kind:\"skill_select\",targets:[]}");
                check(caseName+"_keeps_physical_card","data entity "+A+" data.sgs.hand[{id:131}]");
                if(mode==0) {
                    eq(caseName+"_immediate_dialog",one.shown,chainShown+1);
                    if(count==2)clickName(one,P1,"SGS_Test_One",false);
                    if(count>=1)clickName(one,P1,"SGS_Test_Two",false);
                    click(one,P1,14);
                } else {
                    eq(caseName+"_no_dialog",one.shown,chainShown);
                    check(caseName+"_immediate_heads","items entity "+P1+" hotbar.1 minecraft:player_head[minecraft:custom_data~{sanguosha:{head:1b,target:3}}]");
                    if(count==2)drop(one,0);
                    if(count>=1)drop(one,1);
                    one.getInventory().setSelectedSlot(0);swap(one);as(P1,"sanguosha:input/tick");
                }
                pump(24);
                eq(caseName+"_source_chain",cmd("scoreboard players get "+A+" sgs_chain"),count==2?1:0);
                eq(caseName+"_victim_chain",cmd("scoreboard players get "+T+" sgs_chain"),count>=1?1:0);
                eq(caseName+"_source_tabletop_turn",(int)tabletop(helper,1).getYRot(),count==2?90:0);
                eq(caseName+"_victim_tabletop_turn",(int)tabletop(helper,3).getYRot(),count>=1?-90:-180);
                eq(caseName+"_recast_draws_only_when_empty",cmd("data get entity "+A+" data.sgs.hand"),count==0?1:0);
                check(caseName+"_finishes_choice","score "+C+" sgs_wait matches 0");
                eq(caseName+"_restores_hand_mode",cmd("scoreboard players get "+P1+" sgs_headmode"),0);
            }
            for(int mode=0;mode<2;mode++) {
                resetAction();cmd("scoreboard players set "+C+" sgs_aimmode "+mode);
                cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:131}]");sync();drop(one,0);
                if(mode==0)click(one,P1,13);else drop(one,8);
                check("chain_cancel_keeps_card_mode"+mode,"data entity "+A+" data.sgs.hand[{id:131}]");
                check("chain_cancel_closes_choice_mode"+mode,"score "+C+" sgs_wait matches 0");
            }
            cmd("data modify entity "+C+" data.sgs.deck set from storage sanguosha:test saved_deck");
            resetAction();cmd("scoreboard players set "+C+" sgs_aimmode 1");
            cmd("data modify entity "+C+" data.sgs.prompt set value {actor:1,source:1,target:3,prompt_kind:\"skill_select\",skill:\"iron_chain\",selected:[],targets:[],target_objects:[],spec:{min_cards:0,max_cards:0,equipment:0,min_targets:1,max_targets:1,target:\"any\"},accept:\"sanguosha:engine/noop\",reject:\"sanguosha:engine/noop\",prompt_text:{text:\"选人\"}}");
            cmd("scoreboard players set "+C+" sgs_wait 1");cmd("scoreboard players set "+C+" sgs_need 1");as(P1,"sanguosha:ui/open");
            check("precision_skill_uses_heads_without_dialog","score "+P1+" sgs_headmode matches 1");
            drop(one,1);check("head_q_selects_target","data entity "+C+" data.sgs.prompt{targets:[3]}");
            drop(one,1);check("second_head_q_cancels_target","data entity "+C+" data.sgs.prompt{targets:[]}");
            drop(one,0);drop(one,1);check("head_selection_limit_replaces_oldest","data entity "+C+" data.sgs.prompt{targets:[3]}");
            eq("head_selection_stays_within_limit",cmd("data get entity "+C+" data.sgs.prompt.target_objects"),1);
            one.getInventory().setSelectedSlot(1);swap(one);as(P1,"sanguosha:input/tick");
            check("head_f_confirms_skill_selection","score "+C+" sgs_wait matches 0");
            check("confirmed_skill_restores_hand_mode","score "+P1+" sgs_headmode matches 0");
            resetAction();cmd("scoreboard players set "+C+" sgs_aimmode 1");
            cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:1}]");
            cmd("data modify entity "+C+" data.sgs.prompt set value {actor:1,source:1,target:3,prompt_kind:\"skill_select\",skill:\"rende\",selected:[{id:1,zone:\"hand\"}],targets:[],target_objects:[],spec:{min_cards:1,max_cards:160,equipment:0,min_targets:1,max_targets:1,target:\"other\"},accept:\"sanguosha:engine/noop\",reject:\"sanguosha:engine/noop\",prompt_text:{text:\"选择赠牌\"}}");
            cmd("scoreboard players set "+C+" sgs_wait 1");cmd("scoreboard players set "+C+" sgs_need 1");as(P1,"sanguosha:ui/open");
            check("variable_cost_skill_keeps_material_dialog","score "+P1+" sgs_headmode matches 0");
            click(one,P1,18);check("material_dialog_switches_to_heads_explicitly","score "+P1+" sgs_headmode matches 1");
            drop(one,1);one.getInventory().setSelectedSlot(1);swap(one);as(P1,"sanguosha:input/tick");
            check("variable_cost_head_selection_confirms","score "+C+" sgs_wait matches 0");
            continuousDialogChecks();
            conversionChecks();
            resetAction();as(P1,"sanguosha:input/context");
            cmd("scoreboard players set "+C+" sgs_music 1");cmd("scoreboard players set "+P1+" sgs_musicttl 0");
            int musicBefore=one.observedConnection.recordSounds;as(P1,"sanguosha:audio/tick");
            eq("bgm_uses_audible_records_channel",one.observedConnection.recordSounds,musicBefore+1);
            eq("bgm_volume_matches_mild_track",Math.abs(one.observedConnection.lastRecordVolume-0.16f)<0.0001f?1:0,1);
            int musicDuration=cmd("scoreboard players get "+P1+" sgs_musicttl");
            int musicStarted=cmd("scoreboard players get "+P1+" sgs_musicat");
            int refreshStops=one.observedConnection.stoppedSounds;
            as(C,"sanguosha:ui/refresh");
            eq("ui_refresh_keeps_bgm_playing",one.observedConnection.recordSounds,musicBefore+1);
            eq("ui_refresh_does_not_stop_bgm",one.observedConnection.stoppedSounds,refreshStops);
            eq("ui_refresh_keeps_bgm_start_time",cmd("scoreboard players get "+P1+" sgs_musicat"),musicStarted);
            for(int i=0;i<20;i++)as(P1,"sanguosha:audio/tick");
            eq("repeated_audio_polls_do_not_shorten_track",cmd("scoreboard players get "+P1+" sgs_musicttl")>musicDuration-20?1:0,1);
            eq("repeated_audio_polls_do_not_restart_track",one.observedConnection.recordSounds,musicBefore+1);
            var musicLevelData=(net.minecraft.world.level.storage.ServerLevelData)server.overworld().getLevelData();
            long musicWorldTime=musicLevelData.getGameTime();
            try {
                musicLevelData.setGameTime(musicWorldTime+10000);
                as(P1,"sanguosha:audio/tick");
            } finally {musicLevelData.setGameTime(musicWorldTime);}
            eq("world_tick_time_does_not_restart_bgm",one.observedConnection.recordSounds,musicBefore+1);
            cmd("execute store result score #music_test_now sgs_ctx run stopwatch query sanguosha:music 20");
            cmd("scoreboard players operation "+P1+" sgs_musicat = #music_test_now sgs_ctx");
            cmd("scoreboard players remove "+P1+" sgs_musicat "+(musicDuration-20));
            as(P1,"sanguosha:audio/tick");
            eq("bgm_does_not_restart_before_full_duration",one.observedConnection.recordSounds,musicBefore+1);
            eq("bgm_waits_while_time_remains",cmd("scoreboard players get "+P1+" sgs_musicttl")>0?1:0,1);
            cmd("scoreboard players remove "+P1+" sgs_musicat 20");as(P1,"sanguosha:audio/tick");
            eq("bgm_restarts_once_after_full_duration",one.observedConnection.recordSounds,musicBefore+2);
            int stopBefore=one.observedConnection.stoppedSounds;cmd("scoreboard players set "+C+" sgs_music 0");as(P1,"sanguosha:audio/tick");
            eq("bgm_toggle_off_sends_stop",one.observedConnection.stoppedSounds>stopBefore?1:0,1);
            int lightningParticles=two.observedConnection.particles;as(P2,"sanguosha:feedback/lightning_player");
            eq("lightning_has_visible_bolt_particles",two.observedConnection.particles>=lightningParticles+50?1:0,1);
            resetAction();cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            sync();one.getInventory().setSelectedSlot(0);swap(one);as(P1,"sanguosha:input/tick");
            eq("f_ends_play_without_discarding_held_card",cmd("data get entity "+A+" data.sgs.hand"),1);
            check("f_queues_discard_phase","data entity "+C+" data.sgs.queue[{fn:\"sanguosha:turn/discard\"}]");
            check("f_restores_ordinary_offhand","items entity "+P1+" weapon.offhand minecraft:torch");
            eq("f_restores_offhand_count",one.getOffhandItem().getCount(),7);
            cmd("scoreboard players set "+C+" sgs_phase 5");cmd("scoreboard players set "+A+" sgs_hp 1");
            cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:2}]");sync();
            cmd("data modify entity "+C+" data.sgs.queue set value []");
            check("discard_phase_has_menu_in_ninth_slot","items entity "+P1+" hotbar.8 minecraft:paper[minecraft:custom_data~{sanguosha:{menu:1b}}]");
            drop(one,0);
            check("q_discards_backend_card_in_discard_phase","data entity "+A+" data.sgs.hand[{id:2}]");
            eq("q_discard_keeps_exactly_one_remaining_card",cmd("data get entity "+A+" data.sgs.hand"),1);
            resetAction();cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("scoreboard players set "+C+" sgs_aimmode 1");sync();drop(one,0);
            check("precision_target_does_not_spend_card_early","data entity "+A+" data.sgs.pending{id:19}");
            check("precision_target_uses_real_player_head","items entity "+P1+" hotbar.1 minecraft:player_head[minecraft:custom_data~{sanguosha:{head:1b,target:3}}]");
            drop(one,1);
            check("q_head_selects_without_spending_card","data entity "+A+" data.sgs.pending.target_objects[{seat:3}]");
            one.getInventory().setSelectedSlot(1);swap(one);as(P1,"sanguosha:input/tick");pump(5);
            check("f_confirms_head_and_uses_card_on_selected_player","data entity "+C+" data.sgs.prompt{prompt_kind:\"jink\",actor:3}");
            resetAction();cmd("data modify entity "+A+" data.sgs.hand set value []");cmd("data modify entity "+A+" data.sgs.hand append from storage sanguosha:catalog cards[{id:19}]");
            cmd("data modify entity "+T+" data.sgs.hand set value []");cmd("scoreboard players set "+T+" sgs_hp 1");sync();drop(one,0);pump(5);
            for(int i=0;i<20&&cmd("scoreboard players get "+C+" sgs_state")==2;i++) {
                if(cmd("scoreboard players get "+C+" sgs_wait")==1) {
                    int seat=cmd("scoreboard players get "+C+" sgs_need");click(seat==1?one:two,seat==1?P1:P2,13);
                }
                pump(5);
            }
            check("real_players_finish_a_match","score "+C+" sgs_state matches 3");
            check("opponent_elimination_awards_correct_team","score "+C+" sgs_win matches 1");
            eq("victory_message_has_no_snbt_quotes",chat(one,"红队获胜").getString().equals("[三国杀] 红队获胜")?1:0,1);
            pump(160);
            check("finished_match_returns_to_lobby","score "+C+" ct_state matches 0");
            check("return_to_lobby_restores_cloth","entity @e[tag=sgs.visual,scores={sgs_vid=1}]");
            check("return_to_lobby_restores_box","entity @e[tag=sgs.visual,scores={sgs_vid=2}]");
            check("cleanup_preserves_real_inventory","items entity "+P1+" inventory.0 minecraft:emerald");
            eq("cleanup_preserves_real_inventory_count",one.getInventory().getItem(9).getCount(),5);
            check("cleanup_preserves_real_offhand","items entity "+P1+" weapon.offhand minecraft:torch");
            eq("cleanup_preserves_real_offhand_count",one.getOffhandItem().getCount(),7);
            cmd("tag "+P1+" add ct.settings_actor");as(C,"sanguosha:settings/open");
            chooseSetting("自选（所有未选武将）");
            as(C,"cardtable:game/start");cmd("function sanguosha:system/tick");
            eq("free_team_first_player_has_all_heroes",cmd("data get entity "+C+" data.sgs.prompt.choices"),45);
            eq("free_team_full_grid_opens_for_player",one.lastDialog.common().title().getString().equals("三国杀 · 选择武将")?1:0,1);
            check("free_team_last_hero_is_clickable","data entity "+A+" data.sgs.allowed[{code:745}]");
            int freeNonce=cmd("scoreboard players get "+P1+" sgs_nonce");
            int freeOpened=one.shown;
            for(int tick=0;tick<50;tick++)cmd("function sanguosha:system/tick");
            eq("free_general_window_survives_idle",one.shown,freeOpened);
            eq("free_general_nonce_survives_idle",cmd("scoreboard players get "+P1+" sgs_nonce"),freeNonce);
            command(one.createCommandSourceStack(),"trigger sgs_ui set "+(freeNonce*10000+745));as(P1,"sanguosha:ui/receive");
            cmd("function sanguosha:system/tick");
            eq("free_team_next_player_has_remaining_generals",cmd("data get entity "+C+" data.sgs.prompt.choices"),44);
            eq("free_team_selected_hero_removed",cmd("execute if data entity "+C+" data.sgs.prompt.choices[{id:45}]"),-999);
            check("free_team_second_player_still_sees_hero_twenty_four","data entity "+T+" data.sgs.allowed[{code:724}]");
            freeNonce=cmd("scoreboard players get "+P2+" sgs_nonce");
            command(two.createCommandSourceStack(),"trigger sgs_ui set "+(freeNonce*10000+724));as(P2,"sanguosha:ui/receive");
            check("free_team_distinct_heroes_chosen","score "+A+" sgs_hero matches 45");
            check("free_team_second_choice_committed","score "+T+" sgs_hero matches 24");
            check("free_team_finishes_selection","score "+C+" sgs_setup matches 0");
            expansionUiChecks();
            as(C,"sanguosha:game/abort");
            if(Boolean.getBoolean("fimel.test.commonDialogs")) {
            cmd("data merge storage uno:ui {phase:{text:\"等待另一名玩家\"},top:{text:\"牌\"},color:{text:\"红\"},direction:\"顺时针\",selected:{text:\"无\"},grid:{text:\"\"},controls:[],close:104}");
            int beforeWait=one.shown;
            cmd("execute as "+P1+" run function uno:ui/show with storage uno:ui");
            eq("uno_off_turn_empty_controls_opens",one.shown,beforeWait+1);
            eq("uno_off_turn_uses_notice",one.lastDialog instanceof NoticeDialog?1:0,1);
            cmd("data merge storage doudizhu:ui {status:{text:\"等待出牌\"},last_play:{text:\"无\"},grid:{text:\"\"},controls:[]}");
            beforeWait=one.shown;
            cmd("execute as "+P1+" run function doudizhu:dialog/show with storage doudizhu:ui");
            eq("doudizhu_empty_controls_opens",one.shown,beforeWait+1);
            cmd("tag "+P1+" add sk.viewer");
            cmd("scoreboard players set "+C+" sk_state 2");cmd("scoreboard players set "+C+" sk_turn 3");
            cmd("scoreboard players set "+C+" sk_epoch 1");cmd("scoreboard players set #view_seat sk_ctx 1");
            cmd("data modify storage skull:ui view set value {seat:1}");
            beforeWait=one.shown;as(C,"skull:ui/build");
            eq("skull_waiting_player_window_opens",one.shown,beforeWait+1);
            eq("skull_waiting_window_uses_notice",one.lastDialog instanceof NoticeDialog?1:0,1);
            cmd("data merge storage catan:ui {title:\"卡坦岛\",phase:\"等待\",turn_name:{text:\"玩家\"},guidance:{text:\"\"},private:{text:\"\"},public:{text:\"\"},note:{text:\"\"},columns:2,buttons:[]}");
            beforeWait=one.shown;
            cmd("execute as "+P1+" run function catan:ui/show with storage catan:ui");
            eq("catan_empty_selection_window_opens",one.shown,beforeWait+1);
            cmd("data merge storage magical_athlete:ui {title:\"胡闹运动会\",public:{text:\"\"},private:{text:\"\"},detail:{text:\"\"},buttons:[],close:1}");
            beforeWait=one.shown;
            cmd("execute as "+P1+" run function magical_athlete:ui/show with storage magical_athlete:ui");
            eq("athlete_empty_selection_window_opens",one.shown,beforeWait+1);
            }
            spectatorChecks(helper);
            System.out.println("SGS_PLAY_FINISHED "+passed);helper.succeed();
        } catch(Throwable error) {
            error.printStackTrace();System.out.println("SGS_PLAY_FAILED "+error.getMessage());helper.fail(error.toString());
        }
    }
}
