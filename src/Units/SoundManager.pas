{I have no idea what im doing lol}
unit SoundGenerator;

interface
uses
	Sound;

const
	squareWaveSynth = 1;
	freqDurationCmd = 40;

type
	NoteList = array[1..8] of Integer;

function OpenSoundChannel: OSErr;

function PlayTone (freq, duration: Integer): OSErr;

function PlayNotes (freqs: NoteList; noteCount, duration: Integer): OSErr;

procedure CloseSoundChannel;

implementation

var
	gChan: SndChannelPtr;

function OpenSoundChannel: OSErr;

	begin
		OpenSoundChannel := SndNewChannel(gChan, squareWaveSynth, 0, nil);
	end;

function PlayTone (freq, duration: Integer): OSErr;
	var
		cmd: SndCommand;
	begin
		cmd.cmd := freqDurationCmd;
		cmd.param1 := duration;
		cmd.param2 := freq;
		PlayTone := SndDoCommand(gChan, cmd, TRUE);
	end;

function PlayNotes (freqs: NoteList; noteCount, duration: Integer): OSErr;
	var
		i: Integer;
		err: OSErr;
	begin
		err := noErr;
		for i := 1 to noteCount do
			err := PlayTone(freqs[i], duration);
		PlayNotes := err;
	end;

end.