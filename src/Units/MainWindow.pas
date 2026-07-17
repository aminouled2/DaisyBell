{Had to read documentiation from a literal book for this.. feeling like a real programmer from the 80s now.}
{Book: Inside Macintosh}

unit MainWindow;

interface

uses
	Memory, QuickDraw, OSUtils, OSEvents, ToolUtils, Packages;

function CreateMainWindow (title: Str255; bounds: Rect): WindowPtr;
procedure RunEventLoop (w: WindowPtr);

implementation

var
	gDone: Boolean;

procedure DrawContent (w: WindowPtr);
	begin
		SetPort(w);
		MoveTo(20, 40);
		DrawString('Hello World!');
		FrameRect(w^.portRect);
	end;

function CreateMainWindow (title: Str255; bounds: Rect): WindowPtr;
	var
		w: WindowPtr;
	begin
		w := NewWindow(nil, bounds, title, true, documentProc, WindowPtr(-1), true, 0);
		ShowWindow(w);
		DrawContent(w);
		CreateMainWindow := w;
	end;

procedure HandleEvent (w: WindowPtr; theEvent: EventRecord);
	var
		whichWindow: WindowPtr;
		part: Integer;

	begin
		case theEvent.what of {i cant tell u why i find this so funny lmao}
			updateEvt: 
				begin
					BeginUpdate(WindowPtr(theEvent.message));
					DrawContent(w);
					EndUpdate(WindowPtr(theEvent.message));
				end;
			mouseDown: 
				begin
					part := FindWindow(theEvent.where, whichWindow);
					case part of
						inGoAway: 
							if TrackGoAway(whichWindow, theEvent.where) then
								gDone := true;
						inDrag: 
							DragWindow(whichWindow, theEvent.where, screenBits.bounds);
					end;
				end;
			keyDown, autoKey: 
				if BitAnd(theEvent.modifiers, cmdKey) <> 0 then
					if Chr(BitAnd(theEvent.message, charCodeMask)) = '.' then
						gDone := true
		end;
	end;

procedure RunEventLoop (w: WindowPtr);
	var
		theEvent: EventRecord;

	begin
		gDone := false;
		repeat
			if GetNextEvent(everyEvent, theEvent) then
				HandleEvent(w, theEvent);
		until gDone;
	end;
end.