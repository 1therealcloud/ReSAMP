.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _enableTimedebug:byte
extern _renderStartTimeHigh:byte
extern _renderStartTimeLow:byte
extern _renderTimerPauseCount:byte
extern _renderTimerPauseTimeHigh:byte
extern _renderTimerPauseTimeLow:byte
extern _timerFunction:byte
public _ZN6CTimer6ResumeEv
public loc_561a3d
.text segment byte public use32 'CODE'
_ZN6CTimer6ResumeEv:
mov al, byte ptr ds:[_enableTimedebug]
test al, al
je short loc_561a3d
dec dword ptr ds:[_renderTimerPauseCount]
jne short loc_561a3d
call dword ptr ds:[_timerFunction]
sub eax, dword ptr ds:[_renderTimerPauseTimeLow]
sbb edx, dword ptr ds:[_renderTimerPauseTimeHigh]
mov ecx, dword ptr ds:[_renderStartTimeLow]
add ecx, eax
mov eax, dword ptr ds:[_renderStartTimeHigh]
adc eax, edx
mov dword ptr ds:[_renderStartTimeLow], ecx
mov dword ptr ds:[_renderStartTimeHigh], eax
loc_561a3d:
ret
db 090h,090h
.text ends
end
