# The texts

There are **168**, with the program and the line they are on. The translations are ours. Where there is a `#` goes a number.

## Who signs it

On the title: **PONYCA PRESENTS, SPI SIMULATION GAME**; the rights belong to **TSR Inc.**, of Lake Geneva, Wisconsin, which licenses it to **Pony Inc.**; the program, by both, 1986.

And in the program's comments, which do not appear on screen: "Computer Game System & Program by **Yasunori Tanioka**".


## AUTOEXEC.BAS

| Line | Original | In English |
|---|---|---|
| 210 | [1] MAP LOAD | [1] Load a map |
| 220 | [2] MAP MAKE | [2] Make a map |
| 230 | Push [1] or [2] | Push [1] or [2] |
| 10030 | コノ ディスケット ニハ コレ イジョウ Map Data ガ ハイリマセン ! | No more map data will fit on this diskette! |
| 10040 | Format ヲ シタ アタラシイ ディスケット ヲ ヨウイ シテ | Get a new, formatted diskette, |
| 10050 | Drive [A] ニ セット シタ アト Hit Return Key ! | put it in drive A and then hit the RETURN key! |
| 10130 | コノ ディスケット ニハ スデニ DATA ガ ハイッテイマス | This diskette already has data on it |
| 10140 | ケシテ イイデス カ ? [Y] or [N] | Is it all right to erase it? [Y] or [N] |
| 11110 | [1] ヘイチ | [1] Plain |
| 11130 | [2] モ リ | [2] Woods |
| 11150 | [3] カ ワ | [3] River |
| 11170 | [4] ドウロ | [4] Road |
| 11190 | [5] タテモノ | [5] Building |
| 12290 | W A I T ! | Wait! |
| 12510 | カーソル ハ [A],[W],[S],[Z] デ 9 マス ,カーソル キーデ 1 マス ウゴキマス | The cursor moves 9 squares with A, W, S and Z, and 1 square with the cursor keys |
| 12600 | [1]-[5] ヲ オスト チケイ ガ キマリ ヲ ツケ Return キーデ Map Make ハ END ! | Press 1 to 5 to set the ground; the RETURN key ends Map Make! |
| 15010 | コノ Map ヲ SAVE シマスカ ? [Y] or [N] | Save this map? [Y] or [N] |
| 15100 | テキ ノ シレイブ ハ ドコニ シマスカ ? | Where do you want the enemy headquarters? |
| 17200 | MAP ノ ナマエ ハ (20 モジ イナイ !) | The map's name (20 characters at most!) |
| 18020 | イマ ツクッタ Map デ PLAY シマスカ ? [Y] or [N] | Play the map you have just made? [Y] or [N] |
| 30200 | PUSH [0] - [ | Push [0] to [...] |
| 30350 | コレデ Play ? [Y] or [N] or [M]=MENU | Play this one? [Y] or [N] or [M]=menu |
| 32200 | W a i t M o m e n t | Wait a moment |
| 35010 | コノ ディスケット ニハ Map Data ガ アリマセン | There is no map data on this diskette |
| 35020 | タダシイ ディスケット ヲ Drive [A] ニ イレタ アト | Put the right diskette in drive A and then |
| 35030 | Hit Return Key | hit the RETURN key |
| 35510 | コノ ディスケット ニハ Main Program ガ アリマセン | The main program is not on this diskette |
| 35520 | タダシイ ディスケット ヲ Drive [A] ニ イレタ アト | Put the right diskette in drive A and then |
| 35530 | Hit Return Key | hit the RETURN key |
| 59100 | ディスケット ニ カキコミ デキマセン ! | Cannot write to the diskette! |
| 59110 | ディスケット ノ スィッチ ヲ | Set the diskette's switch |
| 59120 | カキコミ カノウ ナ ジョウタイ ニ シタ アト | to the position that allows writing and then |
| 59130 | Hit Return Key ! | hit the RETURN key! |

## INI

| Line | Original | In English |
|---|---|---|
| 110 | カンニング モード デハ | In cheating mode, |
| 110 | メイレイ ノ トキ ニ | when giving orders, |
| 110 | テン キー ノ [/] キー ヲ オシテ ! | press the / key on the numeric keypad! |
| 60614 | シャゲキ | Riflemen; and, as an order, fire |
| 60614 | シキカン | Commander |
| 60615 | キカンジュウ | Machine gun |
| 60618 | ナ シ | None |
| 60618 | サクテキ | Search for the enemy |
| 60618 | ケイカイ | Guard |
| 60618 | キョウコウ | Forced advance |
| 60618 | シャゲキ | Riflemen; and, as an order, fire |
| 60620 | シセン・シャセン ハ ? | Line of sight and line of fire? |
| 60621 | N=ナシ, M=50%, Y=イレル | N: no; M: 50%; Y: yes |
| 60627 | ゲーム レベル ハ ? | Game level? |
| 60628 | L=カンニング , H=ジッセン | L: cheating; H: real combat |
| 60636 | テキ ノ レベル ハ ? | Enemy level? |
| 60637 | 1=Low , 9=High 1-9 | 1=low, 9=high, 1-9 |
| 60648 | シャゲキ | Riflemen; and, as an order, fire |
| 60648 | シキカン | Commander |
| 60649 | キカンジュウ | Machine gun |
| 60651 | [1]シュウチュウ,[2]クウテイ,[3]シントウ | [1] Concentrated, [2] paratroops, [3] infiltration |
| 60662 | ニ ヒガイ ! | has losses! |
| 60677 | Loading Main Program | Loading Main Program |
| 60677 | テキ シレイブ ハ | The enemy headquarters is at |
| 60705 | Hit Ret Key! | Hit the RETURN key! |
| 60734 | Turn ### | Turn ### |
| 60737 | Point ### | Points ### |

## MAIN

| Line | Original | In English |
|---|---|---|
| 1040 | ハ | : (goes after the squad's name) |
| 1050 | クギヅケデ メイレイデキマセン! | is pinned down and cannot be given orders! |
| 1100 | ニ タイスル メイレイハ? | : what are the orders? |
| 1110 | [0]ナシ,[1]サクテキ,[2]ケイカイイドウ | [0] None, [1] search, [2] guarded move |
| 1120 | [3]キョウコウ,[4]シャゲキ,[5]クギヅケ | [3] Forced advance, [4] fire, [5] take cover |
| 1220 | テキノ メイレイ! | The enemy's orders! |
| 2520 | テキ サクセン! | Enemy operation! |
| 3120 | ト オナジスクェアニ | : in the same square |
| 3130 | テキブタイ アリ! | there is an enemy squad! |
| 4050 | ダンヤクホキュウ セイコウ! | : ammunition supply successful! |
| 4300 | ダンヤクホキュウ シッパイ! | : ammunition supply failed! |
| 5020 | ノ クギヅケジョウタイヲ | is pinned down: |
| 5030 | [Y]=カイジョ ,[N]=ソノママ | [Y] release it, [N] leave it as it is |
| 5110 | カイジョ シッパイ! | Release failed! |
| 5300 | カイジョ セイコウ ! | Release successful! |
| 10050 | ドノブタイヘ メイレイ? A-L | Orders for which squad? A-L |
| 10060 | [@]=All Pass,[0]=Pass1 | [@] pass all, [0] pass one |
| 10210 | ヘノ メイレイ | : orders |
| 10240 | サクテキ! | Search! |
| 10250 | イドウ! | Move! |
| 10260 | シャゲキ! | Fire! |
| 10270 | サクテキ! | Search! |
| 10280 | イドウ! | Move! |
| 10300 | [1]サクテキ , [2]イドウ? | [1] Search or [2] move? |
| 10590 | メイレイ トウタツセズ! | The order did not get through! |
| 11010 | X=## Y=## ノテキニタイシ | Against the enemy at X=## Y=## |
| 11020 | ワガ ## ブタイガ コウゲキカノウ | ## of our squads can attack |
| 11120 | コウゲキサンカ? [Y]or[N] | : join the attack? [Y] or [N] |
| 16150 | ガコウゲキヲ ウケテイマス! | is under attack! |
| 16250 | ヒガイ ナシ! | No losses! |
| 16260 | ゼンメツ! | Wiped out! |
| 16270 | メイ ヒガイ! | men lost! |
| 20020 | メガスクェアNo ##ー## | Megasquare No. ##-## |
| 20030 | カーソル・キー デキイロイ カーソルヲ | Move the yellow cursor with the cursor keys |
| 20030 | ウゴカシテ Ret Key | and press RETURN |
| 20370 | ##ー## ニテキブタイ ! | Enemy squad at ##-##! |
| 20500 | テキ ハッケン デキズ ! | No enemy found! |
| 25020 | ドコ ヘ イドウ ? | Move where? |
| 25410 | ヘイドウ シマス! | : moving there! |
| 25417 | テキシレイブ センキョ! | Enemy headquarters captured! |
| 25420 | キンセツコウゲキ シマスカ?[Y]or[Other] | Close attack? [Y] or [other] |
| 26000 | センセンリダツ? [Y]or[N] | Withdraw from the front? [Y] or [N] |
| 30130 | ハ サンカ? [Y]or[N]? | : joins in? [Y] or [N]? |
| 30710 | コウゲキカノウナ テキハ ハッケンデキズ! | No enemy found that can be attacked! |
| 30800 | シャゲキ? [Y]or[N] | Fire? [Y] or [N] |
| 30850 | ナンカイ コウゲキ? [1]-[#] | How many attacks? [1]-[#] |
| 30910 | ドコ ヲ ?; | Where? |
| 30980 | タテモノニ アタッタ! | It hit a building! |
| 30990 | トチュウ キ ニアタッタ! | It hit a tree on the way! |
| 31100 | テキ ハッケンデキズ ! | No enemy found! |
| 31240 | コウカ ナシ! | No effect! |
| 31250 | センカ アリ! | A hit! |
| 31260 | テキブタイ カイメツ! | Enemy squad destroyed! |
| 35040 | モ コウゲキニ サンカ? | : joins the attack too? |
| 35045 | [Y]or[Other]? | [Y] or [other]? |
| 35200 | テキ ソンザイセズ! | No enemy there! |
| 40095 | X=## Y=## ヘノ コウゲギ | Attack on X=## Y=## (the original says kougegi, a typo) |
| 40140 | コウカ ナシ! | No effect! |
| 40150 | テキニ ヒガイ! | Losses for the enemy! |
| 40600 | テキ | Enemy: |
| 40600 | ブタイ ゼンメツ | squads wiped out |
| 45010 | X=## Y=## ノ タタカイ | The fight at X=## Y=## |
| 45320 | ヒガイ | Losses: |
| 45320 | ミカタ=## テキ=## | ours ##, theirs ## |
| 45420 | ゼンメツ! | Wiped out! |
| 45600 | テキ | Enemy: |
| 45600 | ブタイ ゼンメツ! | squads wiped out! |
| 54000 | Hit Any Key ! | Hit any key! |
| 55540 | クギヅケ | Pinned |
| 58000 | Help Mode ! | Help Mode! |
| 58160 | Hit Ret Key! | Hit the RETURN key! |
| 59010 | Turn ### | Turn ### |
| 59110 | Point ### | Points ### |
| 60110 | クギヅケ | Pinned |
| 60220 | ジライダ! | A mine! |
| 60230 | ゼンメツ! | Wiped out! |
| 60240 | メイ ヒガイ! | men lost! |

## END

| Line | Original | In English |
|---|---|---|
| 130 | キカン ハ ニンム トチュウ デ トウボウ ! | You deserted in the middle of your mission! |
| 140 | キカン ハ ミゴト ニ ニンム タッセイ ! | You accomplished your mission splendidly! |
| 170 | セイゾンシャ シボウシャ センセンリダツ | Survivors / Dead / Withdrawn from the front |
| 180 | ワガグン : | Our forces: |
| 180 | テキ グン : | Enemy forces: |
| 190 | ニン | men |
| 190 | ニン | men |
| 200 | ニン | men |
| 200 | ニン | men |
| 210 | ニン | men |
| 210 | ニン | men |
| 220 | テンサイ テキ ナ シキ ノウリョク ダ ! | You command like a genius! |
| 230 | ユウシュウ ナ シキ ノウリョク ダ ガ | Your command is excellent, but... |
| 240 | ヒジョウニ ユウシュウ ナ シキ ノウリョク ダ ! | Your command is outstanding! |
| 250 | シキ ノウリョク ハ マア マア ダガ | Your command is not too bad, but... |
| 260 | ヨリ イッソウ ノ ドリョク ヲ モトム ! | Greater effort is demanded of you! |
| 270 | ドリョク ガ タリナイ ! | You are not trying hard enough! |
| 280 | Low レベル デ レンシュウ シテ ! | Practise at the low level! |
| 290 | センポウ ヲ カエテミタラ ? | How about changing your tactics? |
| 300 | ジッセン レベル ハ 10ネン ハヤイ! | You are ten years too early for real combat! |
| 310 | ナニ ヲ カンガエテイルノダ ? | What are you thinking of? |
| 320 | ショセン カンニング デノ ショウリ ダヨ ! | After all, it is a victory by cheating! |
| 330 | Hit Any Key ! | Hit any key! |

## MAPTITLE

| Line | Original | In English |
|---|---|---|
| 1 | アノ ハシ ヲ ネラエ | Aim for that bridge |
| 2 | シンリン チタイ ヲ トッパ セヨ | Break through the forest zone |
| 3 | タイガ ヲ コエテ | Across the great river |
| 4 | スイゴウ チタイ ニ シンニュウ セヨ | Enter the land of waterways |
| 5 | ヘイゲン ノ ムコウ | Beyond the plain |
| 6 | シガイチ ヘ トツニュウ セヨ | Storm into the city |
| 7 | シロ ノ ナカ ニ ネムレ | Sleep inside the castle |
| 8 | アルゴス ヨウサイ コウリャクセン | The assault on Fort Argos |
