unit SoundGenerator;

interface

  uses
    Sound;

  const
    kMiddleC = 60; 
	kMaxNotes = 64; { wenn nicht reicht einfach mehr lol }

  type
    NoteList = array[1..kMaxNotes] of Integer;
	DurationList = array[1..kMaxNotes] of Integer;

  function OpenSoundChannel: OSErr;
  function PlayTone(midiNote, duration: Integer): OSErr;
  function PlaySequence(notes: NoteList; durations: DurationList; noteCount: Integer): OSErr;
  procedure CloseSoundChannel;

implementation

  var
    gChan: SndChannelPtr;

  function OpenSoundChannel: OSErr;
  begin
    OpenSoundChannel := SndNewChannel(gChan, squareWaveSynth, 0, NIL);
  end;

  function PlayTone(midiNote, duration: Integer): OSErr;
  var
    cmd: SndCommand;
    err: OSErr;
  begin
    cmd.cmd := freqDurationCmd;
    cmd.param1 := duration;
    cmd.param2 := midiNote;
    err := SndDoCommand(gChan, cmd, FALSE);  

    if err = noErr then
    begin
      cmd.cmd := quietCmd;     
      cmd.param1 := 0;
      cmd.param2 := 0;
      err := SndDoCommand(gChan, cmd, FALSE);
    end;

    PlayTone := err;
  end;

  function PlaySequence(notes: NoteList; durations: DurationList; noteCount: Integer): OSErr;
  var
    i: Integer;
    err: OSErr;
  begin
    err := noErr;
    for i := 1 to noteCount do
      err := PlayTone(notes[i], durations[i]);
    PlaySequence := err;
  end;

  procedure CloseSoundChannel;
  var
    err: OSErr;
  begin
    err := SndDisposeChannel(gChan, FALSE);
  end;

end.