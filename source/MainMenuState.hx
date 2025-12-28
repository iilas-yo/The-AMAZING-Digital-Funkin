package;

import ExtraVars.ExraVars;
import flixel.addons.display.FlxBackdrop;
#if desktop
import Discord.DiscordClient;
#end
import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.FlxCamera;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.math.FlxMath;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import lime.app.Application;
import editors.MasterEditorMenu;
import flixel.util.FlxTimer;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import flixel.input.keyboard.FlxKey;
import transitions.*;

using StringTools;

class MainMenuState extends MusicBeatState
{
	public static var psychEngineVersion:String = '0.6.2'; //This is also used for Discord RPC
	public static var curSelected:Int = 0;

	var menuItems:FlxTypedSpriteGroup<FlxSprite>;
	var creditsItems:FlxTypedSpriteGroup<FlxSprite>;
	private var camGame:FlxCamera;
	public static var finishedFunnyMove:Bool = false;
	
	var optionShit:Array<String> = ['play', 'options', 'quit'];
	var credits:Array<String> = ['Torresmo (Director)', 'John9Doe (3D Artist)', 'Zeinth (Musician)', 'Slingmingo (Musician)', 'JDogg (Charter)', 'Mechardz (VA)', 'Iilas (Coder)', 'Luscious (Coder)','Gooseworx (Creator of TADC)'];

	var newCursor:StupidFuckingCursorDumb;
	var camCursor:FlxCamera;

	var logo:FlxSprite;
	var sky:FlxSprite;
	var clown:FlxSprite;
	var landscape:FlxSprite;

	var bubbleCred:FlxSprite;

	var creditsStuff:FlxSprite;
	var creditsFont:FlxText;

	public static var muteKeys:Array<FlxKey> = [FlxKey.ZERO];
	public static var volumeDownKeys:Array<FlxKey> = [FlxKey.NUMPADMINUS, FlxKey.MINUS];
	public static var volumeUpKeys:Array<FlxKey> = [FlxKey.NUMPADPLUS, FlxKey.PLUS];

	var semiTrans:FlxSprite = null;

	var lusciousMSGlink:String = 'https://youtu.be/uC2g7G1B3Yk';

	var curWeek:WeekData;
	var songArray:Array<String> = ['Disarray','my-new-name'];

	override function create()
	{
		#if MODS_ALLOWED
		Paths.pushGlobalMods();
		#end
		WeekData.loadTheFirstEnabledMod();

		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();

		FlxG.mouse.visible = false;


		#if bubbleTran
		persistentUpdate = true;

		FlxTransitionableState.defaultTransIn = ShapeTransitionSubstate;
		FlxTransitionableState.defaultTransOut = ShapeTransitionSubstate;

		transIn = FlxTransitionableState.defaultTransIn;
		transOut = FlxTransitionableState.defaultTransOut;

		FlxTransitionableState.skipNextTransOut=true;
		// FlxTransitionableState.skipNextTransIn=true;
		#end

		FlxG.game.focusLostFramerate = 60;
		FlxG.sound.muteKeys = muteKeys;
		FlxG.sound.volumeDownKeys = volumeDownKeys;
		FlxG.sound.volumeUpKeys = volumeUpKeys;
		FlxG.keys.preventDefaultKeys = [TAB];

		PlayerSettings.init();
		
		camCursor = new FlxCamera(0);
        camCursor.bgColor = 0;
        FlxG.cameras.add(camCursor,false);

		#if desktop
		// Updating Discord Rich Presence
		if (!DiscordClient.isInitialized)
			{
				DiscordClient.initialize();
				Application.current.onExit.add (function (exitCode) {
					DiscordClient.shutdown();
				});
			}
		DiscordClient.changePresence("In the Menus", null);
		#end



		var lusMSG = new haxe.Http("https://raw.githubusercontent.com/Luscious77/Gimmick/main/Amazing-Digital-Circus/json/mod.json");
		lusMSG.onData = function(data:String) {
			var parsedJson:Dynamic = haxe.Json.parse(data);
			if (parsedJson.link != null || parsedJson.link != '')
				lusciousMSGlink = parsedJson.link;
		}
		lusMSG.request();
		
		if (!ExraVars.sawIntro)
			FlxG.sound.playMusic(Paths.music('MainMenu'));
	
		camGame = new FlxCamera();
		FlxG.cameras.reset(camGame);
		FlxG.cameras.setDefaultDrawTarget(camGame, true);

		camCursor = new FlxCamera(0);
        camCursor.bgColor = 0;
		camCursor.alpha = 0;
        FlxG.cameras.add(camCursor,false);

		sky = new FlxSprite().loadGraphic(Paths.image('mainmenu/sky'));
		sky.antialiasing = false;
		sky.setGraphicSize(1280, 960);
		sky.scrollFactor.set(1.15,1.05);
		sky.visible = false;
		sky.scale.set(3,3);
		sky.screenCenter();
		add(sky);

		clown = new FlxSprite(300, 500).loadGraphic(Paths.image('mainmenu/clown'));
		clown.antialiasing = false;
		clown.setGraphicSize(1280, 960);
		clown.scrollFactor.set(0.95, 0.95);
		clown.screenCenter();
		clown.visible = false;
		clown.scale.set(3,3);
		add(clown);

		landscape = new FlxSprite(300, 500).loadGraphic(Paths.image('mainmenu/landscape'));
		landscape.antialiasing = false;
		landscape.setGraphicSize(1280, 960);
		landscape.scrollFactor.set(0.95, 0.95);
		landscape.screenCenter();
		landscape.visible = false;
		landscape.scale.set(3,3);
		add(landscape);

		

		bubbleCred = new FlxSprite(25, 1270).loadGraphic(Paths.image('mainmenu/bubble'));
		bubbleCred.antialiasing = false;
		// bubbleCred.scrollFactor.set(0.95, 0.95);
		bubbleCred.scale.set(1.42,2);
		bubbleCred.visible = false;
		add(bubbleCred);

		logo = new FlxSprite();
		logo.frames =  Paths.getSparrowAtlas('mainmenu/logo');
		logo.animation.addByPrefix('anim', 'anim', 24, false);
		logo.animation.addByPrefix('idle', 'idle', 1);
		logo.setGraphicSize(1280, 960);
		logo.antialiasing = false;
		logo.screenCenter();
		add(logo);

		// creditsStuff = new FlxSprite(320, -20).loadGraphic(Paths.image('mainmenu/CreditsStuff'));
		// creditsStuff.antialiasing = false;
		// creditsStuff.scrollFactor.set(1, 1);
		// creditsStuff.scale.set(1.75, 1.75);
		// add(creditsStuff);

		newCursor = new StupidFuckingCursorDumb(0,0,camCursor);
        add(newCursor); 

		menuItems = new FlxTypedSpriteGroup<FlxSprite>();
		add(menuItems);

		creditsItems = new FlxTypedSpriteGroup<FlxSprite>();
		creditsItems.alpha = 0;
		add(creditsItems);

		var scale:Float = 2;

		for (i in 0...optionShit.length)
			{
				var offset:Float =  1050 - (Math.max(optionShit.length, 4) - 4) * 10;
				var menuItem = new FlxSprite(-500, (i * 110)  + offset);
				menuItem.scale.x = scale;
				menuItem.scale.y = scale;
				menuItem.frames = Paths.getSparrowAtlas('mainmenu/menu_' + optionShit[i]);
				menuItem.animation.addByPrefix('idle', optionShit[i] + " idle", 24);
			    menuItem.animation.addByPrefix('selected', optionShit[i] + " press", 24);
				menuItem.animation.play('idle');
				menuItem.ID = i;
				menuItem.screenCenter(X);
				menuItems.add(menuItem);
				menuItem.scrollFactor.set(1, 1);
				menuItem.antialiasing = false;
				menuItem.updateHitbox();
		}

		creditsFont = new FlxText(0,FlxG.height, '-Credits-');
		creditsFont.setFormat(Paths.font("Jouzu-Regular.otf"), 18, FlxColor.BLACK);
		creditsFont.antialiasing = true;
		creditsFont.scrollFactor.set(1, 1);
		creditsFont.y = 1210;
		creditsFont.x = 50;
		creditsFont.alpha = 0;
		add(creditsFont);

		for (i in 0...credits.length) {
			var txt:FlxText = new FlxText(0,FlxG.height, credits[i]);
			txt.setFormat(Paths.font("Jouzu-Regular.otf"), 18, FlxColor.BLACK);
			txt.antialiasing = true;
			txt.scrollFactor.set(1, 1);
			txt.y = 1250 + (i * 30);
			creditsItems.add(txt);
			txt.ID = i;
	    }

		changeItem();

		if (!ExraVars.sawIntro) {
			intro();
		}else{
			trace("saw intro");
			sky.visible = true;
			clown.visible = true;
			landscape.visible = true;

			// bubbleCred.y = 670;
			bubbleCred.visible = true;
			
			sky.visible = true;
			logo.animation.play('idle');
			camCursor.alpha = 1;
			menuItems.y =  -500;
			creditsItems.alpha = 1;
			creditsItems.y = - 600;
			creditsFont.alpha = 1;
			creditsFont.y = 600;
			if (FlxG.sound.music.name == 'MainMenu'){
				FlxG.sound.music.stop();

				if (!FlxG.sound.music.playing){
					FlxG.sound.playMusic(Paths.music('MainMenu2'),0.4);
				}
			} else {
				if (!FlxG.sound.music.playing){
					FlxG.sound.playMusic(Paths.music('MainMenu2'),0.4);
				}
			}
		}

		PlayState.changeAspectRatio('4:3');
		
		super.create();
		FlxG.save.bind('funkin', 'ninjamuffin99');
		ClientPrefs.loadPrefs();
	}

	function intro(){
		new FlxTimer().start(15, function(timer:FlxTimer){
			logo.animation.play('anim');
		});
		new FlxTimer().start(15.5, function(timer:FlxTimer){
			FlxG.camera.flash(0xffffff, 1.5);
			sky.visible = true;
			clown.visible = true;
			landscape.visible = true;
			bubbleCred.visible = true;
			sky.visible = true;
		});
		new FlxTimer().start(16.5, function(timer:FlxTimer){

			// FlxTween.tween(bubbleCred, {y: bubbleCred.y - 600}, 1.5, {ease: FlxEase.quadInOut});

			FlxTween.tween(menuItems, {y: menuItems.y - 500}, 1.5, {ease: FlxEase.quadInOut});
			FlxTween.tween(creditsFont, {y: creditsFont.y - 600}, 2.1, {ease: FlxEase.quadInOut});
			FlxTween.tween(creditsFont, {alpha: 1}, 1.9);
			FlxTween.tween(creditsItems, {y: creditsItems.y - 600}, 2.1, {ease: FlxEase.quadInOut});
			FlxTween.tween(creditsItems, {alpha: 1}, 1.9);
			FlxTween.tween(camCursor, {alpha: 1}, 1.5);
		});
		ExraVars.sawIntro = true;
	}

	var selectedSomethin:Bool = false;

	var canClick:Bool = true;
	var usingMouse:Bool = false;
	var mouseThing = true;

	var xx:Float = 0;
    var yy:Float = 0;

    var mx:Float = 0;
    var my:Float = 0;

    var lerpVal = 0.015;
    function mouseLook() {
    
        mx = (FlxG.mouse.screenX - 640) / 10;
        my = (FlxG.mouse.screenY - 320) / 10;
    
        xx = FlxMath.lerp(xx, mx,lerpVal);
        yy = FlxMath.lerp(yy, my, lerpVal);
    
        FlxG.camera.scroll.x = xx;
        FlxG.camera.scroll.y = yy;
    }
	
	override function update(elapsed:Float)
	{
		bubbleCred.y = creditsFont.y + 60;

		if (FlxG.sound.music != null)
			Conductor.songPosition = FlxG.sound.music.time;

		super.update(elapsed);
		
		newCursor.mouseWaiting = FlxG.mouse.pressed;

		mouseLook();

		var ctrl = FlxG.keys.justPressed.CONTROL;
		
		// #if debug
		if (FlxG.keys.justPressed.SPACE)
			choosePlay();
		// #end

		if(ctrl)
		{
			persistentUpdate = false;
			openSubState(new GameplayChangersSubstate());
		}
		
		menuItems.forEach(function(spr:FlxSprite)
			{
				if(usingMouse)
				{
					if(!FlxG.mouse.overlaps(spr))
						spr.animation.play('idle');
				}
		
				if (FlxG.mouse.overlaps(spr))
				{
					if(canClick)
					{
						curSelected = spr.ID;
						usingMouse = true;
						spr.animation.play('selected');
					}
						
					if(FlxG.mouse.pressed && canClick)
					{
						switch (optionShit[curSelected]) {
							 
							default: 
								selectSomething();
						}
					}
				}
				spr.updateHitbox();
			});

		creditsItems.forEach(function(spr:FlxSprite)
			{
				if(usingMouse)
				{
					if(!FlxG.mouse.overlaps(spr))
						spr.color = FlxColor.BLACK;
				}
		
				if (FlxG.mouse.overlaps(spr))
				{
					if(canClick)
					{
						curSelected = spr.ID;
						usingMouse = true;
						spr.color = FlxColor.WHITE;
					}
						
					if(FlxG.mouse.pressed && canClick)
					{
						switch (credits[curSelected]) {
							 
							default: 
								urlSelect();
						}
					}
				}
				spr.updateHitbox();
			});
		}

	function selectSomething()
		{
			FlxG.sound.play(Paths.sound('mod/pop'),0.3);
				selectedSomethin = true;
				canClick = false;
	
				menuItems.forEach(function(spr:FlxSprite)
				{
					if (curSelected != spr.ID)
					{
						goToState();
					}
				});
		}
	function urlSelect() {
		switch (credits[curSelected])
		{
			case 'Torresmmo (Director)':
				CoolUtil.browserLoad('https://twitter.com/Torrmate');
			case 'John9Doe (3D Artist)':
				CoolUtil.browserLoad('https://twitter.com/Pr1nter3');
			case 'Zeinth (Musician)':
				CoolUtil.browserLoad('');
			case 'Slingmingo (Musician)':
				CoolUtil.browserLoad('https://youtube.com/@slingmingo?si=jJ92lWBHb07nPzMq');
			case 'JDogg (Charter)':
				CoolUtil.browserLoad('https://twitter.com/Honored_JDogg/media');
			case 'Mechardz (VA)':
				CoolUtil.browserLoad('https://twitter.com/MechNINJ4');
			case 'Iilas (Coder)':
				CoolUtil.browserLoad('https://www.youtube.com/channel/UCjRvT3g1YtdZ6NyB9ty1esA');
			case 'Luscious (Coder)':
				CoolUtil.browserLoad(lusciousMSGlink);
			case 'Gooseworx (Creator of TADC)':
				CoolUtil.browserLoad('https://twitter.com/GooseworxMusic');
		}
	}
	function goToState()
	{
		FlxG.sound.play(Paths.sound('mod/win','shared'));

	    switch (optionShit[curSelected])
	    {
		    case 'play':
				// FlxTween.tween(bubbleCred, {y: bubbleCred.y + 500}, 1.2, {ease: FlxEase.quadInOut});

			    FlxTween.tween(menuItems, {y: menuItems.y + 500}, 1.2, {ease: FlxEase.quadInOut});
				FlxTween.tween(creditsItems, {y: creditsItems.y + 600}, 1.2, {ease: FlxEase.quadInOut});
				FlxTween.tween(creditsFont, {y: creditsFont.y + 600}, 1.2, {ease: FlxEase.quadInOut});
			    FlxTween.tween(logo, {y: logo.y - 500}, 1.2, {ease: FlxEase.quadInOut});
			    FlxTween.tween(camCursor, {alpha: 0}, 1);
			    FlxTween.tween(FlxG.camera, {zoom: 1.5}, 1.2, {ease: FlxEase.quadInOut});
			    FlxTween.tween(FlxG.camera, {alpha: 0}, 1.2, {ease: FlxEase.quadInOut});

				
				FlxG.sound.music.fadeOut(2, 0);

				
			new FlxTimer().start(1.75, function(timer:FlxTimer){
				choosePlay();
			});

			case 'options':
			    LoadingState.loadAndSwitchState(new options.OptionsState());
		    case 'quit':
				#if desktop
			    Sys.exit(1);
				#end
	    }
    }

	function choosePlay(){
		PlayState.storyWeek = 0;
		PlayState.storyDifficulty = 0;
     	curWeek = WeekData.weeksLoaded.get(WeekData.weeksList[0]);
      	PlayState.storyPlaylist = songArray;
     	PlayState.isStoryMode = true;
      	PlayState.SONG = Song.loadFromJson(PlayState.storyPlaylist[0], PlayState.storyPlaylist[0]);
     	LoadingState.loadAndSwitchState(new PlayState(), true);
	}

	function changeItem(huh:Int = 0)
		{
			if (finishedFunnyMove)
			{
				curSelected += huh;
	
				if (curSelected >= menuItems.length)
					curSelected = 0;
				if (curSelected < 0)
					curSelected = menuItems.length - 1;
			}
	}

	private var sickBeats:Int = 1;
	public static var closedState:Bool = false;
	override function beatHit()
	{
		super.beatHit();

		if (sickBeats % 2 == 0)
		{
			logo.scale.set(3, 3);
			FlxTween.tween(logo, {'scale.x': 2.775, 'scale.y': 2.775}, 0.5, {ease: FlxEase.quartOut});
		}

		if(!closedState) 
		{
			sickBeats++;
		}

	}
}

