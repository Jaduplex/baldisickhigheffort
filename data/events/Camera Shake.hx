// coded by sillyborja, json taken and modified from another event
function onEvent(e:EventGameEvent) {
	if (e.event.name != "Camera Shake")
		return;

	// shake values

	var power:Float = e.event.params[0];
	var duration:Float = Conductor.stepCrochet / 1000 * e.event.params[1];
	var cam:FlxCamera = Reflect.field(this, e.event.params[2]);
	var isTween:Bool = e.event.params[3];

	// tween values

	var tween_name:String = e.event.params[2] + "Shake";
	var tween_duration:Float = Conductor.stepCrochet / 1000 * e.event.params[4];
	var tween_ease:FlxEase = CoolUtil.flxeaseFromString(e.event.params[5], e.event.params[6]);
	var tween:FlxTween = eventsTween.get(tween_name);
	tween?.cancel();

	if (isTween)
		eventsTween.set(tween_name, FlxTween.num(cam._fxShakeIntensity, power, tween_duration, {
			ease: tween_ease
		}, (num:Float) -> cam.shake(num, duration, null, true)));
	else
		cam.shake(power, duration, null, true);
}
