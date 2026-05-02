var beatCts:Map<String, Float> = [
	'baldi-sick' => 2
];

function onStartCountdown(e) {
	e.cancel();

	var eBeatCt = 2;

	if (beatCts.exists(curSong.toLowerCase())) {
		eBeatCt = beatCts.get(curSong.toLowerCase());
	}

	startedCountdown = true;
	Conductor.songPosition = 0;
	Conductor.songPosition -= (Conductor.crochet * eBeatCt) * introLength - Conductor.songOffset;

	if (introLength > 0) {
		var swagCounter:Int = 0;
		startTimer = new FlxTimer().start((Conductor.crochet * eBeatCt) / 1000, (tmr:FlxTimer) -> {
			countdown(swagCounter++);
		}, introLength);
	}
}

function onCountdown(e) {
		e.scale = 1;
		e.sprite.screenCenter();
		e.sprite.camera = camHUD;
}
