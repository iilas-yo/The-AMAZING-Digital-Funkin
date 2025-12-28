package shaders;

import flixel.FlxSprite;
import flixel.system.FlxAssets.FlxShader;
import openfl.display.BitmapData;
import openfl.display.ShaderInput;
import openfl.utils.Assets;
import flixel.FlxG;
import openfl.Lib;

import openfl.display3D.Context3DWrapMode;
import openfl.display3D.Context3DTextureFilter;
class Shader3DFloor extends FlxShader {
    @:glFragmentSource('
    #pragma header

    uniform float curveX;
    uniform float curveY = 0.05;
    
    void main() {
        vec2 pos = openfl_TextureCoordv;
        vec2 newPos = vec2((openfl_TextureCoordv.x * (1.0 - openfl_TextureCoordv.y)) + ((openfl_TextureCoordv.x + curveX) * openfl_TextureCoordv.y), openfl_TextureCoordv.y * (1 + curveY));
        gl_FragColor = flixel_texture2D(bitmap, newPos);
    }
    ')
    public function new(){
      super();
      curveX.value = [0];
      curveY.value = [0];
    }
}