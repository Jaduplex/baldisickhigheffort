var darkenTween:FlxTween;

function postCreate() {
	darkenSolid = new FlxSprite(boyfriend.x - 1400, boyfriend.y - 600).makeGraphic(FlxG.width * 4, FlxG.height * 4, FlxColor.BLACK);
	darkenSolid.scrollFactor.set();
	darkenSolid.alpha = 0;

	var lowestIndex:Int = 99999999999;
	for (i => strumLine in strumLines.members) {
		if (members.indexOf(strumLine.characters[0]) < lowestIndex) {
			lowestIndex = members.indexOf(strumLine.characters[0]);
		}
	}

	insert(lowestIndex, darkenSolid);
}

function onEvent(e) {
	if (e.event.name == 'Darken Background') {
		if (darkenTween != null)
			darkenTween.cancel();

		var _val:Float = e.event.params[0];
		var _tweened:Bool = e.event.params[1];
		var _ease = CoolUtil.flxeaseFromString(e.event.params[2], e.event.params[3]);
		var _time:Float = ((Conductor.crochet / 1000) / 4) * e.event.params[4];

		if (_tweened)
			darkenTween = FlxTween.tween(darkenSolid, {alpha: _val}, _time, {ease: _ease});
		else
			darkenSolid.alpha = _val;
	}

	if (curSong == "staten-incursion") {
		var char = strumLines.members[2].characters[0];
		remove(char, true);
		insert(members.indexOf(dad), char);
		add(char);
	}
}
