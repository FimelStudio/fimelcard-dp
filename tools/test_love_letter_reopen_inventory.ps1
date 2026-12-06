$ErrorActionPreference='Stop'
$taskRoot=Split-Path $PSScriptRoot -Parent
$taskVersion=Get-Item -LiteralPath (Join-Path $taskRoot '../../../..')
$taskConfig=Get-Content -LiteralPath (Join-Path $taskVersion.FullName ($taskVersion.Name+'.json')) -Raw | ConvertFrom-Json
$taskQa=Join-Path ([IO.Path]::GetTempPath()) ('fimel-love-letter-reopen-'+[guid]::NewGuid().ToString('N'))
$taskPack=Join-Path $taskQa 'packs/check'
New-Item -ItemType Directory -Path "$taskPack/data/check/test_instance","$taskPack/data/cardtable/function/i18n" -Force | Out-Null
& robocopy "$taskRoot/data/love_letter" "$taskPack/data/love_letter" /E /MT:8 /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null
if($LASTEXITCODE -ge 8){throw 'QA copy failed'}
& robocopy "$taskRoot/data/cardtable/function/i18n" "$taskPack/data/cardtable/function/i18n" /E /MT:8 /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null
'{"pack":{"min_format":107,"max_format":107,"description":"Love Letter reopen inventory regression"}}' | Set-Content -LiteralPath "$taskPack/pack.mcmeta" -Encoding utf8
'{"type":"minecraft:function","environment":"minecraft:default","function":"check:test","max_ticks":1200,"required":true,"setup_ticks":1,"structure":"minecraft:empty"}' | Set-Content -LiteralPath "$taskPack/data/check/test_instance/test.json" -Encoding utf8
# Reproduce the old guard only inside the disposable test copy.
$runtime=Get-Content -LiteralPath "$taskRoot/data/love_letter/function/direct/hand_item.mcfunction" -Raw
$runtime=$runtime.Replace(' unless items entity @s hotbar.$(slot) minecraft:purple_dye[minecraft:custom_data~{love_letter:{tool:1b,reopen:1b,table:$(table)}}]','')
New-Item -ItemType Directory -Path "$taskPack/data/check/function" -Force | Out-Null
$runtime | Set-Content -LiteralPath "$taskPack/data/check/function/legacy_hand.mcfunction" -Encoding utf8
& robocopy "$taskRoot/data/uno" "$taskPack/data/uno" /E /MT:8 /R:0 /W:0 /NFL /NDL /NJH /NJS /NP | Out-Null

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
  var profile=new com.mojang.authlib.GameProfile(UUID.randomUUID(),name);var p=new ServerPlayer(level.getServer(),level,profile,ClientInformation.createDefault());
  var cookie=net.minecraft.server.network.CommonListenerCookie.createInitial(p.getGameProfile(),false);
  var connection=new net.minecraft.network.Connection(net.minecraft.network.protocol.PacketFlow.SERVERBOUND);new io.netty.channel.embedded.EmbeddedChannel(connection);
  level.getServer().getPlayerList().placeNewPlayer(connection,p,cookie);p.connection.handleAcceptPlayerLoad(new net.minecraft.network.protocol.game.ServerboundPlayerLoadedPacket());
  p.setGameMode(GameType.SURVIVAL);p.setPos(x,-60,z);p.entityTags().add(name);return p;
 }






 static void has(String item,int slot,String predicate,boolean wanted,String reason){c("execute store success score #item qa.perf run execute if items entity @a[tag="+item+",limit=1] hotbar."+slot+" "+predicate);ok((score("#item","qa.perf")==1)==wanted,reason);}
 static void test(GameTestHelper helper){h=helper;level=h.getLevel();source=level.getServer().createCommandSourceStack().withLevel(level).withPosition(net.minecraft.world.phys.Vec3.atLowerCornerOf(h.absolutePos(new net.minecraft.core.BlockPos(1,2,1)))).withSuppressedOutput();h.startSequence().thenExecute(()->{}).thenIdle(20).thenExecute(()->{
 for(String obj:new String[]{"qa.perf","ct_id","ct_state","ct_game","ct_paused","ll_ctx","ll_table","ll_seat","ll_epoch","ll_state","ll_select_epoch","ll_select_actor","ll_alive","ll_hand","ll_extra","un_ctx","un_table","un_seat","un_state","un_turn","ll_exact"})c("scoreboard objectives add "+obj+" dummy");
 c("summon minecraft:marker ~ ~ ~ {Tags:[\"ct.controller\",\"ll.controller\",\"qa.table\"]}");for(String setting:new String[]{"ct_id 101","ct_state 1","ct_game 17","ll_state 2","ll_epoch 7","ll_select_epoch -1"})c("scoreboard players set @e[tag=qa.table] "+setting);
 c("summon minecraft:marker ~ ~ ~ {Tags:[\"ll.part\",\"qa.part\"]}");for(String setting:new String[]{"ct_id 101","ll_seat 1","ll_alive 1","ll_hand 2","ll_extra -1"})c("scoreboard players set @e[tag=qa.part] "+setting);
 var p=player("qa.p1",-142,106);p.setPos(source.getPosition());p.entityTags().add("ll.player");p.entityTags().add("ct.player");c("scoreboard players set @a[tag=qa.p1] ct_id 101");c("scoreboard players set @a[tag=qa.p1] ll_table 101");c("scoreboard players set @a[tag=qa.p1] ll_seat 1");
 c("execute as @a[tag=qa.p1] run function love_letter:input/ensure_reopen");has("qa.p1",8,"minecraft:purple_dye[minecraft:custom_data~{love_letter:{reopen:1b,table:101}}]",true,"recovery dye uses dedicated ninth slot");c("item replace entity @a[tag=qa.p1,limit=1] hotbar.0 from entity @a[tag=qa.p1,limit=1] hotbar.8");c("item replace entity @a[tag=qa.p1,limit=1] hotbar.8 with minecraft:air");
 c("execute as @a[tag=qa.p1] run function check:legacy_hand {slot:0,card:2,epoch:7,owner:1,table:101,model:\"priest\",name:{text:\"priest\"}}");has("qa.p1",0,"*[minecraft:custom_data~{love_letter:{reopen:1b}}]",true,"old guard reproduces blocked hand bug");
 c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",0,"*[minecraft:item_model=\"card:love_letter/hand/priest\",minecraft:custom_data~{love_letter:{hand:1b,card:2,table:101,slot:0}}]",true,"production refresh displays initial hand without using dye");has("qa.p1",8,"*[minecraft:custom_data~{love_letter:{reopen:1b,table:101}}]",true,"legacy recovery item migrates to dedicated ninth slot");
 c("scoreboard players set @e[tag=qa.part] ll_extra 4");c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",1,"*[minecraft:custom_data~{love_letter:{hand:1b,card:4,slot:1}}]",true,"turn draw replaces same-table recovery dye in second hand slot");has("qa.p1",8,"*[minecraft:custom_data~{love_letter:{reopen:1b,table:101}}]",true,"recovery utility stays in ninth slot after next draw");
 for(int i=0;i<3;i++)c("execute as @a[tag=qa.p1] run function love_letter:input/give");c("execute store result score #count qa.perf run clear @a[tag=qa.p1,limit=1] *[minecraft:custom_data~{love_letter:{reopen:1b}}] 0");ok(score("#count","qa.perf")==1,"repeated synchronization does not duplicate recovery tools");
 c("item replace entity @a[tag=qa.p1,limit=1] hotbar.0 with minecraft:stone 32");c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",0,"minecraft:stone",true,"ordinary items remain protected");
 c("item replace entity @a[tag=qa.p1,limit=1] hotbar.0 with minecraft:purple_dye[minecraft:custom_data={love_letter:{tool:1b,reopen:1b,table:202}}]");c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",0,"*[minecraft:custom_data~{love_letter:{reopen:1b,table:202}}]",true,"another table recovery tool remains protected");
 c("item replace entity @a[tag=qa.p1,limit=1] hotbar.0 with minecraft:air");c("scoreboard players set @e[tag=qa.part] ll_extra -1");c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",1,"*[minecraft:custom_data~{love_letter:{hand:1b}}]",false,"removed extra card is cleared");has("qa.p1",0,"*[minecraft:custom_data~{love_letter:{hand:1b,card:2}}]",true,"hand recovers after obstruction is removed");


 c("tag @e[tag=qa.table] add ll.current");c("scoreboard players set @e[tag=qa.table] ll_select_epoch 7");c("scoreboard players set @e[tag=qa.table] ll_select_actor 1");c("execute as @a[tag=qa.p1] run function love_letter:targeting/cancel_item {table:101,owner:1,epoch:7}");has("qa.p1",8,"*[minecraft:custom_data~{love_letter:{head:1b,target:0,table:101}}]",true,"exact targeting cancel control replaces recovery slot intentionally");c("execute as @a[tag=qa.p1] run function love_letter:input/ensure_reopen");has("qa.p1",8,"*[minecraft:custom_data~{love_letter:{head:1b,target:0}}]",true,"periodic recovery never overwrites targeting cancel control");c("execute as @a[tag=qa.p1] run function love_letter:targeting/cancel");has("qa.p1",8,"*[minecraft:custom_data~{love_letter:{reopen:1b,table:101}}]",true,"target cancellation restores recovery item to ninth slot");has("qa.p1",0,"*[minecraft:custom_data~{love_letter:{hand:1b,card:2}}]",true,"target cancellation restores real hand");
  c("item replace entity @a[tag=qa.p1,limit=1] hotbar.8 with minecraft:stone 16");c("execute as @a[tag=qa.p1] run function love_letter:input/give");has("qa.p1",8,"minecraft:stone",true,"love letter ninth-slot foreign item is preserved");has("qa.p1",0,"*[minecraft:custom_data~{love_letter:{hand:1b}}]",true,"foreign ninth-slot item never blocks hand display");
 c("clear @a[tag=qa.p1]");c("tag @a[tag=qa.p1] remove ll.player");c("tag @a[tag=qa.p1] add un.player");c("tag @e[tag=qa.table] add un.controller");for(String setting:new String[]{"ct_game 11","un_state 1","un_turn 1"})c("scoreboard players set @e[tag=qa.table] "+setting);c("scoreboard players set @a[tag=qa.p1] un_table 101");c("scoreboard players set @a[tag=qa.p1] un_seat 1");
 c("execute as @a[tag=qa.p1] run function uno:input/ensure_reopen");has("qa.p1",8,"*[minecraft:custom_data~{uno:{reopen:1b,table:101}}]",true,"UNO waiting player has ninth-slot recovery");has("qa.p1",0,"*",false,"UNO recovery never occupies main tool slot");c("scoreboard players set @e[tag=qa.table] un_state 2");c("execute as @a[tag=qa.p1] run function uno:input/give");has("qa.p1",0,"*[minecraft:custom_data~{uno:{tool:1b,table:101}}]",true,"UNO first turn tool displays without using recovery dye");
 c("item replace entity @a[tag=qa.p1,limit=1] hotbar.3 from entity @a[tag=qa.p1,limit=1] hotbar.0");c("item replace entity @a[tag=qa.p1,limit=1] hotbar.0 from entity @a[tag=qa.p1,limit=1] hotbar.8");c("item replace entity @a[tag=qa.p1,limit=1] hotbar.8 with minecraft:air");c("execute as @a[tag=qa.p1] run function uno:input/give");has("qa.p1",0,"*[minecraft:custom_data~{uno:{tool:1b}}]",true,"UNO legacy misplaced tool recovers to first slot");has("qa.p1",3,"*",false,"UNO legacy duplicate tool is removed");has("qa.p1",8,"*[minecraft:custom_data~{uno:{reopen:1b}}]",true,"UNO legacy recovery moves to ninth slot");
 for(int i=0;i<3;i++)c("execute as @a[tag=qa.p1] run function uno:input/give");c("execute store result score #count qa.perf run clear @a[tag=qa.p1,limit=1] *[minecraft:custom_data~{uno:{tool:1b}}] 0");ok(score("#count","qa.perf")==1,"UNO normal tool is not duplicated");c("execute store result score #count qa.perf run clear @a[tag=qa.p1,limit=1] *[minecraft:custom_data~{uno:{reopen:1b}}] 0");ok(score("#count","qa.perf")==1,"UNO recovery tool is not duplicated");
 c("item replace entity @a[tag=qa.p1,limit=1] hotbar.8 with minecraft:stone 16");c("execute as @a[tag=qa.p1] run function uno:input/give");has("qa.p1",8,"minecraft:stone",true,"UNO ninth-slot ordinary item is preserved");c("item replace entity @a[tag=qa.p1,limit=1] hotbar.8 with minecraft:air");c("execute as @a[tag=qa.p1] run function uno:input/ensure_reopen");has("qa.p1",8,"*[minecraft:custom_data~{uno:{reopen:1b}}]",true,"UNO recovery returns when ninth slot is freed");
  System.out.println("LOVE_LETTER_REOPEN_QA_PASSED: UNO ninth-slot tool, legacy migration, normal item protection, no duplication;  legacy bug reproduced; actual player inventory; opening hand; next card; recovery replenishment; no duplicate tools; foreign item and cross-table protection.");h.succeed();});}
 public static void main(String[] args)throws Exception{
  SharedConstants.tryDetectVersion();net.minecraft.server.Bootstrap.bootStrap();var r=BuiltInRegistries.TEST_FUNCTION;var f=MappedRegistry.class.getDeclaredField("frozen");f.setAccessible(true);f.setBoolean(r,false);Consumer<GameTestHelper> test=Check::test;var key=ResourceKey.create(Registries.TEST_FUNCTION,Identifier.parse("check:test"));Registry.register(r,key,test);var bind=Holder.Reference.class.getDeclaredMethod("bindValue",Object.class);bind.setAccessible(true);bind.invoke(r.getOrThrow(key),test);f.setBoolean(r,true);GameTestMainUtil.runGameTestServer(args,System.out::println);
 }
}
'@
$taskJava | Set-Content -LiteralPath "$taskQa/Check.java" -Encoding utf8
$taskCp = @((Join-Path $taskVersion.FullName ($taskVersion.Name+'.jar')))
foreach ($taskLib in $taskConfig.libraries) { if ($taskLib.downloads.artifact.path) { $taskLibPath = Join-Path (Join-Path $env:APPDATA '.minecraft/libraries') $taskLib.downloads.artifact.path; if (Test-Path -LiteralPath $taskLibPath) { $taskCp += $taskLibPath } } }
@('-Xmx1800m','--class-path',('"'+($taskCp -join ';').Replace('\','/')+'"'),'Check.java','--universe','world','--packs','packs','--tests','check:test') | Set-Content -LiteralPath "$taskQa/java.args" -Encoding utf8
$taskJavaExe = Join-Path $env:APPDATA '.minecraft/runtime/java-runtime-epsilon/bin/java.exe'
Write-Output "Native QA directory: $taskQa"
Push-Location -LiteralPath $taskQa
try {
 & $taskJavaExe '@java.args' 2>&1 | Set-Content -LiteralPath 'qa.log'
 $taskExit = $LASTEXITCODE
 $taskLog = Get-Content -LiteralPath 'qa.log'
 Copy-Item -LiteralPath 'qa.log' -Destination (Join-Path $taskRoot 'tools/love_letter_reopen_qa.log') -Force
 $taskLog | Select-String 'LOVE_LETTER_REOPEN_QA_PASSED|QA_COMMAND|QA_DEBUG|QA_FAST|QA_PRISON|QA_BARRAGE|QA_RAY|QA_ASSERT|check:test failed|tests passed|Check.java:|Couldn.t parse|Failed to load function|Failed to instantiate|Error executing'
 if ($taskExit -ne 0 -or -not ($taskLog -match 'LOVE_LETTER_REOPEN_QA_PASSED') -or ($taskLog -match 'Failed to load function|Failed to instantiate|Error executing')) { $taskLog | Select-Object -Last 35; throw "Native GameTest failed (exit $taskExit). Logs: $taskQa" }
} finally { Pop-Location }

