function create()
    for (s in strumLines)
        for (n in s.data.notes)
            if (n.sLen>0) n.sLen += 15000 / Conductor.getTimeInBPM(n.time);
function postCreate()
    for (s in strumLines)
        for (n in s.data.notes)
            if (n.sLen>0) n.sLen -= 15000 / Conductor.getTimeInBPM(n.time); // without this your chart is screwed
function onNoteHit(e)
    if (e.note.isSustainNote && !(e.note.nextNote?.isSustainNote ?? true))
        e.cancel(); // or you can cancel just the animation, I picked to cancel the whole event because this script added an entire extra note per-sustain trail
function onPostNoteCreation(e)
    if (e.note.nextNote?.getAnimName() == 'holdend' && e.note.getAnimName() != null)
        e.note.animation.rename(e.note.getAnimName(), 'holdend'); // for scripts that detect end of hold notes. If for some reason a script explodes when it sees 2 end hold notes, then rename the animation of the next note to 'hold'