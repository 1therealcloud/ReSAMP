.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer15UpdateVariablesEf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN6CTimer32m_snPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE:byte
extern _ZN6CTimer8game_FPSE:byte
extern __ftol2:near
extern _enableTimedebug:byte
extern _renderStartTimeHigh:byte
extern _renderStartTimeLow:byte
extern _timerFunction:byte
extern timerDef:byte
extern unk_858c4c:byte
extern unk_858c54:byte
public _ZN6CTimer6UpdateEv
public loc_561b4b
public loc_561bf6
public loc_561c16
public loc_561c30
public loc_561c4b
public loc_561c53
public loc_561c6b
.text segment byte public use32 'CODE'
_ZN6CTimer6UpdateEv:
mov ecx, dword ptr ds:[_timerFunction]
sub esp, 0Ch
test ecx, ecx
je near ptr loc_561c6b
mov eax, dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped]
push ebx
push esi
mov esi, dword ptr ds:[_ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE]
mov edx, eax
sub edx, esi
test edx, edx
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
mov byte ptr ds:[_enableTimedebug], 1
jge short loc_561b4b
fadd dword ptr ds:[unk_858c54]
loc_561b4b:
fdivr dword ptr ds:[unk_858c4c]
mov edx, dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE], edx
mov edx, dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE], edx
mov edx, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], edx
mov dword ptr ds:[_ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE], eax
fstp dword ptr ds:[_ZN6CTimer8game_FPSE]
call ecx
mov ecx, dword ptr ds:[_renderStartTimeLow]
mov ebx, dword ptr ds:[_renderStartTimeHigh]
mov esi, eax
sub esi, ecx
mov dword ptr [esp + 0Ch], esi
mov ecx, edx
sbb ecx, ebx
mov bl, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
mov esi, ecx
and ecx, 07FFFFFFFh
mov dword ptr [esp + 010h], ecx
fild qword ptr [esp + 0Ch]
and esi, 080000000h
test bl, bl
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 0Ch], 0
fild qword ptr [esp + 0Ch]
fchs
faddp st(1), st(0)
fstp dword ptr [esp + 8]
jne short loc_561bf6
mov cl, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test cl, cl
jne short loc_561bf6
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_561bf6:
fild dword ptr ds:[timerDef]
mov dword ptr ds:[_renderStartTimeLow], eax
mov eax, dword ptr ds:[timerDef]
test eax, eax
mov dword ptr ds:[_renderStartTimeHigh], edx
jge short loc_561c16
fadd dword ptr ds:[unk_858c54]
loc_561c16:
fdivr dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
test ecx, ecx
fild dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
jge short loc_561c30
fadd dword ptr ds:[unk_858c54]
loc_561c30:
faddp st(1), st(0)
call near ptr __ftol2
pop esi
test bl, bl
mov dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE], eax
pop ebx
jne short loc_561c4b
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_561c53
loc_561c4b:
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
loc_561c53:
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
push edx
call near ptr _ZN6CTimer15UpdateVariablesEf
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add esp, 4
inc eax
mov dword ptr ds:[_ZN6CTimer14m_FrameCounterE], eax
loc_561c6b:
add esp, 0Ch
ret
db 090h
.text ends
end
