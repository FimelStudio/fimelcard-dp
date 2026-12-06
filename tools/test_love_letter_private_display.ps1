$ErrorActionPreference='Stop'
$taskRoot=Split-Path $PSScriptRoot -Parent
$taskVersion=Get-Item -LiteralPath (Join-Path $taskRoot '../../../..')
$taskConfig=Get-Content -LiteralPath (Join-Path $taskVersion.FullName ($taskVersion.Name+'.json')) -Raw | ConvertFrom-Json
$taskQa=Join-Path ([IO.Path]::GetTempPath()) ('fimel-love-letter-private-'+[guid]::NewGuid().ToString('N'))
$taskPack=Join-Path $taskQa 'packs/check'
New-Item -ItemType Directory -Path "$taskPack/data/check/test_instance","$taskPack/data/cardtable/function/i18n" -Force | Out-Null
& robocopy "$taskRoot/data/love_letter" "$taskPack/data/love_letter" /E /MT:8 /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null
if($LASTEXITCODE -ge 8){throw 'QA copy failed'}
& robocopy "$taskRoot/data/cardtable/function/i18n" "$taskPack/data/cardtable/function/i18n" /E /MT:8 /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null
'{"pack":{"min_format":107,"max_format":107,"description":"Love Letter reopen inventory regression"}}' | Set-Content -LiteralPath "$taskPack/pack.mcmeta" -Encoding utf8
'{"type":"minecraft:function","environment":"minecraft:default","function":"check:test","max_ticks":1200,"required":true,"setup_ticks":1,"structure":"minecraft:empty"}' | Set-Content -LiteralPath "$taskPack/data/check/test_instance/test.json" -Encoding utf8
# Keep the old merge behavior only as a regression fixture in the disposable pack.
$legacy=& git -C $taskRoot show HEAD:data/love_letter/function/ui/role.mcfunction
New-Item -ItemType Directory -Path "$taskPack/data/check/function" -Force | Out-Null
$legacy | Set-Content -LiteralPath "$taskPack/data/check/function/legacy_role.mcfunction" -Encoding utf8
$taskJava = @'
import java.util.*;
import java.util.function.*;
import net.minecraft.SharedConstants;
import net.minecraft.core.*;
import net.minecraft.core.registries.*;
import net.minecraft.resources.*;
import net.minecraft.gametest.framework.*;
import net.minecraft.server.level.*;
import net.minecraft.commands.*;
import net.minecraft.world.entity.*;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.GameType;
public class Check {
 static GameTestHelper h;static ServerLevel level;static CommandSourceStack source;
 static void c(String s){level.getServer().getCommands().performPrefixedCommand(source,s);}
 static void ok(boolean v,String m){if(!v)System.out.println("QA_ASSERT "+m);h.assertTrue(v,m);}
 static Entity ent(String tag){for(var e:level.getAllEntities())if(e.isAlive()&&e.entityTags().contains(tag))return e;throw new AssertionError("missing "+tag);}
 static LivingEntity e(String tag){return (LivingEntity)ent(tag);}
 static int n(String tag){int n=0;for(var e:level.getAllEntities())if(e.isAlive()&&e.entityTags().contains(tag))n++;return n;}
 static int score(String who,String obj){var s=level.getScoreboard().getPlayerScoreInfo(net.minecraft.world.scores.ScoreHolder.forNameOnly(who),level.getScoreboard().getObjective(obj));return s==null?0:s.value();}
 static int es(String tag,String obj){return score(ent(tag).getScoreboardName(),obj);}
 static void call(String tag,String fn){c("execute as @e[tag="+tag+"] at @s run function "+fn);}
 static void stepRays(int ticks){for(int i=0;i<ticks;i++)call("qb.sp_ray","mob:queenboss/special/ray_tick");}
 static void close(float got,float wanted,String reason){ok(Math.abs(got-wanted)<.05,reason+" actual="+got+" expected="+wanted);}
 static ServerPlayer player(String name,double x,double z){
  var profile=new com.mojang.authlib.GameProfile(UUID.randomUUID(),name);var p=new Captured(level.getServer(),level,profile);
  var cookie=net.minecraft.server.network.CommonListenerCookie.createInitial(p.getGameProfile(),false);
  var connection=new net.minecraft.network.Connection(net.minecraft.network.protocol.PacketFlow.SERVERBOUND);new io.netty.channel.embedded.EmbeddedChannel(connection);
  level.getServer().getPlayerList().placeNewPlayer(connection,p,cookie);p.connection.handleAcceptPlayerLoad(new net.minecraft.network.protocol.game.ServerboundPlayerLoadedPacket());
  p.setGameMode(GameType.SURVIVAL);p.setPos(x,-60,z);p.entityTags().add(name);return p;
 }







 static class Captured extends ServerPlayer {
  final List<String> messages=new ArrayList<>();
  Captured(net.minecraft.server.MinecraftServer s,ServerLevel l,com.mojang.authlib.GameProfile p){super(s,l,p,ClientInformation.createDefault());}
  public void sendSystemMessage(net.minecraft.network.chat.Component c){sendSystemMessage(c,false);}
  public void sendSystemMessage(net.minecraft.network.chat.Component c,boolean overlay){if(messages!=null)messages.add(c.getString());}
 }
 static void test(GameTestHelper helper){h=helper;level=h.getLevel();source=level.getServer().createCommandSourceStack().withLevel(level).withPosition(net.minecraft.world.phys.Vec3.atLowerCornerOf(h.absolutePos(new net.minecraft.core.BlockPos(1,2,1)))).withSuppressedOutput();h.startSequence().thenIdle(10).thenExecute(()->{
 c("gamerule minecraft:max_command_sequence_length 5000000");for(String obj:new String[]{"qa.perf","ct_id","ct_game","ct_state","ct_paused","ll_ctx","ll_table","ll_seat","ll_hand","ll_actor","ll_target"})c("scoreboard objectives add "+obj+" dummy");
 c("summon marker ~ ~ ~ {Tags:[\"ll.controller\",\"qa.table\"]}");c("scoreboard players set @e[tag=qa.table] ct_id 101");c("scoreboard players set @e[tag=qa.table] ll_actor 1");c("scoreboard players set @e[tag=qa.table] ll_target 2");
 c("summon marker ~ ~ ~ {Tags:[\"ll.part\",\"ll.engine_actor\",\"qa.actor\"]}");c("summon marker ~ ~ ~ {Tags:[\"ll.part\",\"ll.engine_target\",\"qa.target\"]}");c("scoreboard players set @e[tag=ll.part] ct_id 101");c("scoreboard players set @e[tag=qa.actor] ll_seat 1");c("scoreboard players set @e[tag=qa.target] ll_seat 2");
 Captured p1=(Captured)player("qa.p1",0,0),p2=(Captured)player("qa.p2",0,0),p3=(Captured)player("qa.p3",0,0);int seat=0;for(var p:List.of(p1,p2,p3)){p.setPos(source.getPosition());p.entityTags().add("ll.player");p.entityTags().add("ct.player");seat++;c("scoreboard players set "+p.getStringUUID()+" ct_id 101");c("scoreboard players set "+p.getStringUUID()+" ll_table 101");c("scoreboard players set "+p.getStringUUID()+" ll_seat "+seat);}
 c("data modify storage love_letter:ui role set value {text:\"5 \u00b7 \u738b\u5b50\",translate:\"old.prince\",extra:[{text:\"stale\"}]}");c("scoreboard players set #ui_card ll_ctx 2");c("function check:legacy_role");p1.messages.clear();c("tellraw @a[tag=qa.p1] {nbt:\"role\",storage:\"love_letter:ui\",interpret:true}");ok(p1.messages.size()==1&&p1.messages.get(0).contains("5 \u00b7 \u738b\u5b50"),"baseline old merge renders stale Prince even for Priest");
 String[] names={"0 · \u95f4\u8c0d","1 · \u4f8d\u536b","2 · \u7267\u5e08","3 · \u7537\u7235","4 · \u4f8d\u5973","5 · \u738b\u5b50","6 · \u5927\u81e3","7 · \u56fd\u738b","8 · \u5973\u7235","9 · \u516c\u4e3b"};int cases=0;for(String kind:new String[]{"baron","priest","king"})for(int a=0;a<10;a++)for(int b=0;b<10;b++){
 c("data modify storage love_letter:ui role set value {text:\"5 \u00b7 \u738b\u5b50\",translate:\"old.prince\",extra:[{text:\"stale\"}]}");c("scoreboard players set @e[tag=qa.actor] ll_hand "+a);c("scoreboard players set @e[tag=qa.target] ll_hand "+b);call("qa.table","love_letter:engine/private");c("data modify entity @e[tag=qa.table,limit=1] data.ll_private.kind set value \""+kind+"\"");p1.messages.clear();p2.messages.clear();p3.messages.clear();call("qa.table","love_letter:ui/private");ok(p1.messages.size()==1,"actor receives exactly one private message");String message=p1.messages.get(0);ok(message.contains(names[b]),"correct target role "+kind+" "+a+"/"+b+" actual="+message);if(!kind.equals("priest"))ok(message.contains(names[a]),"correct actor role "+a);ok(!message.contains("stale"),"stale extra component removed");ok(p2.messages.size()==(kind.equals("priest")?0:1),"target privacy per role");ok(p3.messages.isEmpty(),"bystander never receives secret identities");if(kind.equals("baron")&&a==2&&b==4)System.out.println("BARON_EXAMPLE "+message);cases++;
 }
 System.out.println("LOVE_LETTER_PRIVATE_QA_PASSED: "+cases+" private result combinations; legacy Prince bug reproduced; actual rendered chat captured; Priest/Handmaid example; no secret leak.");h.succeed();});}
 public static void main(String[] args)throws Exception{
  SharedConstants.tryDetectVersion();net.minecraft.server.Bootstrap.bootStrap();var r=BuiltInRegistries.TEST_FUNCTION;var f=MappedRegistry.class.getDeclaredField("frozen");f.setAccessible(true);f.setBoolean(r,false);Consumer<GameTestHelper> test=Check::test;var key=ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("check:test"));Registry.register(r,key,test);var bind=Holder.Reference.class.getDeclaredMethod("bindValue",Object.class);bind.setAccessible(true);bind.invoke(r.getOrThrow(key),test);f.setBoolean(r,true);GameTestMainUtil.runGameTestServer(args,System.out::println);
 }
}
'@
$taskJava | Set-Content -LiteralPath "$taskQa/Check.java" -Encoding utf8
$taskCp = @((Join-Path $taskVersion.FullName ($taskVersion.Name+'.jar')))
foreach ($taskLib in $taskConfig.libraries) { if ($taskLib.downloads.artifact.path) { $taskLibPath = Join-Path (Join-Path $env:APPDATA '.minecraft/libraries') $taskLib.downloads.artifact.path; if (Test-Path -LiteralPath $taskLibPath) { $taskCp += $taskLibPath } } }
@('-Xmx1800m','-Dfile.encoding=UTF-8','--class-path',('"'+($taskCp -join ';').Replace('\','/')+'"'),'Check.java','--universe','world','--packs','packs','--tests','check:test') | Set-Content -LiteralPath "$taskQa/java.args" -Encoding utf8
$taskJavaExe = Join-Path $env:APPDATA '.minecraft/runtime/java-runtime-epsilon/bin/java.exe'
Write-Output "Native QA directory: $taskQa"
Push-Location -LiteralPath $taskQa
try {
 & $taskJavaExe '@java.args' 2>&1 | Set-Content -LiteralPath 'qa.log'
 $taskExit = $LASTEXITCODE
 $taskLog = Get-Content -LiteralPath 'qa.log'
 Copy-Item -LiteralPath 'qa.log' -Destination (Join-Path $taskRoot 'tools/love_letter_private_qa.log') -Force
 $taskLog | Select-String 'LOVE_LETTER_PRIVATE_QA_PASSED|BARON_EXAMPLE|QA_COMMAND|QA_DEBUG|QA_FAST|QA_PRISON|QA_BARRAGE|QA_RAY|QA_ASSERT|check:test failed|tests passed|Check.java:|Couldn.t parse|Failed to load function|Failed to instantiate|Error executing'
 if ($taskExit -ne 0 -or -not ($taskLog -match 'LOVE_LETTER_PRIVATE_QA_PASSED') -or ($taskLog -match 'Failed to load function|Failed to instantiate|Error executing')) { $taskLog | Select-Object -Last 35; throw "Native GameTest failed (exit $taskExit). Logs: $taskQa" }
} finally { Pop-Location }

