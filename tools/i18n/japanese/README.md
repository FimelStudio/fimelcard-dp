# 日语本地化维护

以资源包 `assets/card/lang/zh_cn.json` 为原文，不从英文转译。各命名空间 JSON 保存“中文语言模板 → 日语译文”，`common.json` 保存通用短语，`overrides.json` 保存逐项修订，`proper_names.json` 保存专名，`wording.json` 统一用词。编号占位符 `%1$s`、`%2$s` 等与中文保持一致，可调整顺序但不能增删；不改运行 ID、字形与按钮命令。

使用自然日语，已有日本发行名优先，避免把英文机械地写成片假名。三国杀武将、技能和牌名采用适当的日文汉字，规则说明译成日语。产品名、品牌及专有英文保留原文，例如 Fimel Card、Fimel Studio、Minecraft、Fast Card、UNO、BetterTitle。作者署名保留。纹理及原音频不翻译。

问答、推理题库中要保留题目与答案的信息边界。方言专名可以保留适当汉字，不要把词义或正确领域添加进题目标题而泄露谜底；完整解释只出现在原本允许查看解释的位置。

参考资料：

- [宝石の煌き／ホビージャパン](https://hobbyjapan.co.jp/splendor/)
- [スカル／ホビージャパン](https://hobbyjapan.games/skull/)
- [デクリプト／すごろくや](https://sugorokuya.jp/p/decrypto)
- [ラブレター／アークライト](https://arclightgames.jp/product/246loveletter/)
- [マジカル・アスリート／アークライト](https://arclightgames.jp/908mnqsup/)

三国杀的定宽图片说明与物品 lore 从 `sanguosha_rules.json` 的完整日语说明重新换行，不逐个翻译原先截断的中文行。日文使用现有中英文排版预留的行数，过长时构建报错，应精简译文，不为新增语言重写玩法函数。字体需要覆盖平假名、片假名及日文汉字，并核对 BetterTitle 的负字距。

构建使用仓库中的本地词句表，不调用在线翻译。新增原文缺少日语时构建必须报错，不默默回退英文或中文。测试日语与中文的键集合、编号参数、品牌原文、日文行宽及字体覆盖。`import_review.py` 可导入与冻结原文列表对应的编号修订。
