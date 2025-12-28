package;

import flixel.util.FlxTimer;
import flixel.input.gamepad.FlxGamepad;
import flash.text.TextField;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxGridOverlay;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import flixel.addons.transition.FlxTransitionableState;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import lime.utils.Assets;


#if windows
import Discord.DiscordClient;
#end

using StringTools;

class ThanksForPlayingState extends MusicBeatState
{

	public static var talk:FlxText;

	public static var secretTalk:FlxText;

	override function create()
	{

        
        FlxG.sound.playMusic(Paths.music('MainMenu2'));

		talk = new FlxText();
		talk.text = "THX FOR PLAYING";
		talk.alignment = CENTER;
		talk.scale.set(4.3,4.3);
		talk.updateHitbox();
		talk.screenCenter();
		add(talk);

		secretTalk = new FlxText(0,talk.y + 200);
		secretTalk.text = "DONT KYS";
		secretTalk.alignment = CENTER;
		secretTalk.scale.set(4.3,4.3);
		secretTalk.updateHitbox();
		secretTalk.screenCenter(X);
		add(secretTalk);
		secretTalk.alpha = 0;

		new FlxTimer().start(10, function(deadTime:FlxTimer)
			{
				FlxTween.tween(secretTalk,{alpha: 0.7}, 5,{ease: FlxEase.linear});
			});
		super.create();
	}
	

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if(controls.ACCEPT){
            #if desktop
			Sys.exit(1);
			#else
			MusicBeatState.switchState(new MainMenuState());
            #end
        }
	}
}