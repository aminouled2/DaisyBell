program Main;

uses
  Memory, QuickDraw, OSUtils, OSEvents, ToolUtils, Packages,
  Sound,
  AppShell, MainWindow, SoundGenerator;

const
  kSongLength = 64;

var
  w: WindowPtr;
  bounds: Rect;
  err: OSErr;
  notes: NoteList;
  durations: DurationList;
  noteIndex: Integer;

procedure Note(pitch, duration: Integer);
begin
  noteIndex := noteIndex + 1;
  notes[noteIndex] := pitch;
  durations[noteIndex] := duration;
end;

procedure InitSong;
begin
  noteIndex := 0;
  Note(70, 366); Note(72, 366); Note(70, 366); Note(72, 366); Note(70, 366); Note(72, 366); Note(69, 366); Note(70, 366); Note(69, 366); Note(70, 366); Note(69, 366); Note(70, 366); Note(67, 366); Note(69, 366); Note(67, 366); Note(69, 366); Note(67, 366); Note(69, 366); Note(66, 366); Note(64, 366); Note(63, 1464); Note(38, 2929); Note(45, 2929); Note(50, 2929); Note(54, 2929); Note(62, 1464); Note(62, 732); Note(67, 732); Note(70, 732); Note(74, 1464); Note(74, 732); Note(72, 732); Note(70, 732); Note(69, 732); Note(70, 2196); Note(67, 366); Note(70, 366); Note(74, 366); Note(79, 1464); Note(79, 732); Note(79, 732); Note(81, 732); Note(77, 366); Note(75, 366); Note(77, 2196); Note(69, 366); Note(74, 366); Note(77, 366); Note(81, 1464); Note(79, 732); Note(77, 732); Note(76, 732); Note(77, 732); Note(79, 1464); Note(77, 732); Note(76, 1464); Note(74, 732); Note(72, 732); Note(70, 732); Note(72, 732); Note(74, 732); Note(72, 732); Note(67, 732); Note(69, 2929);
end;

begin
  InitToolbox;
  InitSong;

  SetRect(bounds, 50, 50, 350, 250);
  w := CreateMainWindow('Hello World!', bounds);

  err := OpenSoundChannel;

  err := PlaySequence(notes, durations, kSongLength);

  RunEventLoop(w);

  CloseSoundChannel;
  DisposeWindow(w);
end.
