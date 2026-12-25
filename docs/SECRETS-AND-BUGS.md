# Secrets and bugs

In brackets, the line of the MAIN program, which is the one for the game itself. We checked them by running it; in several, by changing memory to get there sooner. Two have only been read, and it says so.

## 1. Joint fire never lands where it should

![the attack goes elsewhere](imagenes/gif_buscar.gif)

On finding an enemy, the others can fire at him at once. But the program fires at the square **with the number of the box** you searched, and not at his (11300 and 40010). The enemy is on 12,7 and the attack lands on 4,3. It says "enemy casualties!" and nobody dies.

## 2. Blows at the air pile up

![they add up](imagenes/pantalla_asalto_se_suman.png)

In hand to hand combat, the shots **are not set back to zero** between one assault and the next (35000). Assaulting empty squares adds them up: 15, 30, 45… In twelve assaults, 180 shots. Nobody can stand the next one, a real one.

## 3. The question without an answer

If you tell a squad **with no ammunition** to go ahead and fire, it asks "how many times? From 1 to 0". **No number will do**, and there is no way out: you have to switch off (30850).

## 4. Ammunition below zero

When the enemy fires at you, the ammunition **is taken from your squad**, not from his (16160). And it is only refilled if it is exactly zero (4015): at minus one, it never comes back.

## 5. The warning that never appears

"The ammunition has not arrived!" The program would only say it if there were fewer than four rounds where there are always zero.

## 6. The line of fire, back to front

If the target is in your same row **and to the left**, the game looks at the obstacles on the right (50110). You fire through buildings.

## 7. Enemies that vanish

A weak enemy squad looking for a partner can compare itself **with itself**. It thinks it has reached another, and wipes itself out (15720). It has not happened in our games: we brought it about.

## 8. Free casualties

In hand to hand combat, sometimes one falls even though the count says nobody has died (45400).

## 9. It adds where it should subtract

The one looking for a partner adds the rows instead of subtracting them, and nearly always finds it too far (1340). *Only read.*

## 10. You win, and carry on

When you take the headquarters, the game does not stop: you have to spend or pass the points you have left (25417).

## 11. The impossible headquarters

The editor lets you put the headquarters in column 0, and **nobody can get in there**. *That it lets you, tested; that it cannot be won, read.*

## 12. The new disk is no good

When the editor fills up, it asks for a freshly formatted disk. When you put it in, it looks on it for a file that is not there, and **the program stops**.

## 13. A typo

コウゲギ where it should say コウゲキ, "attack".

## 14. Better dead than far away

If the commander is far away, 91% of the orders fail. If he is **dead**, only 24%. *Measured with 120 orders of each.*

# What was left on the disk

![another program](imagenes/resto_title_pic.png)

- **The loading screen of another program**, cut short: it reads "R.A.D.X.-8" and "LOADING...". It is from 1988 and nothing asks for it. The colours are not its own, which are not there.
- **SAMPLE** is not a sound: it is a test program that paints map 2.
- A repeated map, and a file that starts like the program and goes on with maps.
- **The dates are from the year 2000.** *A guess of ours:* the computer's clock was fourteen years ahead.
