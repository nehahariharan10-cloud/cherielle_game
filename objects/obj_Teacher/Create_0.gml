// Pick a random lecture when the room loads
global.current_lecture = irandom(3); // 0=Italian, 1=Political Theory, 2=Literature, 3=Rhetoric
global.lecture_stage = 0;
talked = false;