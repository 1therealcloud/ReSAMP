.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?StyledText_2:byte
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts16CommandsExecutedE:byte
extern _ZN11CTheScripts18FailCurrentMissionE:byte
extern _ZN11CTheScripts31ReinitialiseSwitchStatementDataEv:near
extern _ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv:near
extern _ZN14CRunningScript18DoDeatharrestCheckEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _opcodeHandlerTable:byte
public _ZN14CRunningScript7ProcessEv
public loc_469f32
public loc_469f3b
public loc_469f4f
public loc_469f60
public loc_469f81
public loc_469f8f
public loc_469f9d
public loc_469fb0
public loc_469ffb
.text segment byte public use32 'CODE'
_ZN14CRunningScript7ProcessEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0D8h]
test eax, eax
je short loc_469f4f
call near ptr _ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv
test al, al
je short loc_469f4f
mov byte ptr ds:[_?StyledText_2], 0
mov eax, dword ptr [esi + 0D8h]
test eax, eax
jge short loc_469f32
mov ecx, dword ptr [esi + 010h]
sub ecx, eax
mov dword ptr [esi + 014h], ecx
jmp short loc_469f3b
loc_469f32:
lea edx, [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [esi + 014h], edx
loc_469f3b:
mov dword ptr [esi + 0D8h], 0
mov dword ptr [esi + 0CCh], 0
loc_469f4f:
mov al, byte ptr [esi + 0C6h]
test al, al
je short loc_469f60
mov ecx, esi
call near ptr _ZN14CRunningScript18DoDeatharrestCheckEv
loc_469f60:
mov al, byte ptr [esi + 0DCh]
test al, al
mov ebx, 1
je short loc_469f9d
cmp byte ptr ds:[_ZN11CTheScripts18FailCurrentMissionE], bl
jne short loc_469f9d
cmp word ptr [esi + 038h], bx
jbe short loc_469f8f
mov ax, word ptr [esi + 038h]
loc_469f81:
dec ax
cmp ax, bx
ja short loc_469f81
mov word ptr [esi + 038h], ax
cmp ax, bx
loc_469f8f:
jne short loc_469f9d
mov word ptr [esi + 038h], 0
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 014h], eax
loc_469f9d:
call near ptr _ZN11CTheScripts31ReinitialiseSwitchStatementDataEv
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 0CCh]
jb short loc_469ffb
loc_469fb0:
inc word ptr ds:[_ZN11CTheScripts16CommandsExecutedE]
mov ecx, dword ptr [esi + 014h]
xor eax, eax
mov ax, word ptr [ecx]
add ecx, 2
mov dword ptr [esi + 014h], ecx
mov edx, eax
and eax, 07FFFh
shr edx, 0Fh
movsx ecx, ax
and dl, bl
mov byte ptr [esi + 0D2h], dl
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov edx, dword ptr [edx*4 + _opcodeHandlerTable]
push ecx
mov ecx, esi
call edx
test al, al
je short loc_469fb0
loc_469ffb:
pop esi
xor al, al
pop ebx
ret
.text ends
end
