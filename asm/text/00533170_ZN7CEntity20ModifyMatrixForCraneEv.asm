.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_533170:near
extern unk_858c54:byte
extern unk_863980:byte
public _ZN7CEntity20ModifyMatrixForCraneEv
public loc_5331f0
public loc_53321f
public loc_533230
.text segment byte public use32 'CODE'
_ZN7CEntity20ModifyMatrixForCraneEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_533170
push eax
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
mov dword ptr fs:[0], esp
sub esp, 04Ch
test al, al
push esi
mov esi, ecx
jne near ptr loc_533230
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne near ptr loc_533230
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je near ptr loc_533230
mov eax, dword ptr [ecx + 4]
add eax, 010h
test eax, eax
je short loc_533230
mov eax, dword ptr [ecx + 4]
add eax, 010h
push 0
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 03FFh
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov dword ptr [esp + 058h], 0
jge short loc_5331f0
fadd dword ptr ds:[unk_858c54]
loc_5331f0:
fmul dword ptr ds:[unk_863980]
push ecx
lea ecx, [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
lea ecx, [esp + 8]
call near ptr _ZNK7CMatrix8UpdateRWEv
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_53321f
mov ecx, dword ptr [eax + 4]
push ecx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_53321f:
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_533230:
mov ecx, dword ptr [esp + 050h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 058h
ret
.text ends
end
