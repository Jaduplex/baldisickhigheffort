function onEvent(e) {
	if (e.event.name == "Hide HUD") {
		camHUD.visible = e.event.params[0] ? false : true;
	}
}
