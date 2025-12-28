package;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxCamera;
import flixel.FlxG;

class StupidFuckingCursorDumb extends FlxSprite
{
	public var mouseInterest:Bool;
    public var mouseWaiting:Bool;
    public var mouseLockon:Bool = true;

	public function new(x:Float = 0, y:Float = 0, ?camera:FlxCamera, scaleX:Float = 1.4, scaleY:Float = 1.4) {
		super(x, y);
        if (camera == null) camera = FlxG.cameras.list[FlxG.cameras.list.length-1];

        frames = Paths.getSparrowAtlas('mainmenu/cursor');
        animation.addByPrefix("idle", "idle0", 1, true);
        animation.addByPrefix("click", "click", 1, true);
        animation.play("idle");
        cameras = [camera];
        scale.x = scaleX;
        scale.y = scaleY;
        updateHitbox();
        antialiasing = false;
	}

    override function update(elapsed:Float){
        super.update(elapsed);

        if (mouseLockon) setPosition(FlxG.mouse.getScreenPosition(camera).x, FlxG.mouse.getScreenPosition(camera).y);
        
        if (mouseWaiting) {
            if (FlxG.mouse.pressed) animation.play(mouseInterest?"click":"click",true);
            else {
                animation.play(mouseInterest?"idle":"idle",true);
            }
        }
    }
}
