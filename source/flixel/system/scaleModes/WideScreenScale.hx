package flixel.system.scaleModes;

import flixel.addons.transition.FlxTransitionableState;
import flixel.system.scaleModes.BaseScaleMode;
import flixel.FlxG;

//taken from yoshi engine!!!!!

class WideScreenScale extends BaseScaleMode
{
    public var width(default, set):Int = 1280;
    public var height(default, set):Int = 720;
    private function set_width(v:Int) {
        width = v;
        return width;
    }
    private function set_height(v:Int) {
        height = v;
        return height;
    }

	override public function updateGameSize(Width:Int, Height:Int):Void
    {
        @:privateAccess
        FlxG.width = width;
        @:privateAccess
        FlxG.height = height;
        
        var ratio:Float = width / height;
        var realRatio:Float = Width / Height;

        var scaleY:Bool = realRatio < ratio;
        if (scaleY)
        {
            gameSize.x = Width;
            gameSize.y = Math.floor(gameSize.x / ratio);
        }
        else
        {
            gameSize.y = Height;
            gameSize.x = Math.floor(gameSize.y * ratio);
        }

        if (FlxG.camera != null)
		{
			var oldWidth:Float = FlxG.camera.width;
			var oldHeight:Float = FlxG.camera.height;

			FlxG.camera.setSize(FlxG.width, FlxG.height);
			FlxG.camera.scroll.x += 0.5 * (oldWidth - FlxG.width);
			FlxG.camera.scroll.y += 0.5 * (oldHeight - FlxG.height);
		}
        updatePlayStateHUD(width, height);

        //FlxTransitionableState.defaultTransOut.region.width = FlxTransitionableState.defaultTransIn.region.width = FlxG.width;
        //FlxTransitionableState.defaultTransOut.region.height = FlxTransitionableState.defaultTransIn.region.height = FlxG.height;
    }

    public static function updatePlayStateHUD(width:Int = 1280, height:Int = 720) {

        FlxG.camera.width = width;
        FlxG.camera.height = height;
		FlxG.worldBounds.set(0, 0, width, height);

        for(cam in FlxG.cameras.list){
			cam.width = FlxG.width;
			cam.height = FlxG.height;
		}
    }

    override function updateGamePosition():Void
    {
        super.updateGamePosition();
        updatePlayStateHUD();
    }

    public function setSize(width:Int, height:Int) {
        this.width = width;
        this.height = height;
    }
}