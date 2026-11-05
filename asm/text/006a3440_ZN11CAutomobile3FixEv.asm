.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN14CDamageManager17ResetDamageStatusEv:near
extern _ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6a3440:near
public _ZN11CAutomobile3FixEv
public loc_6a34a8
public loc_6a34d4
public loc_6a3523
public loc_6a3564
.text segment byte public use32 'CODE'
_ZN11CAutomobile3FixEv:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6a3440
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push ebx
push ebp
push esi
push edi
mov edi, ecx
lea esi, [edi + 05A0h]
mov ecx, esi
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
mov eax, dword ptr [edi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 1
je short loc_6a34a8
push 4
push 2
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 3
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 4
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 5
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6a34a8:
mov al, byte ptr [edi + 042Ah]
mov ecx, dword ptr [edi + 018h]
push 2
and al, 0FEh
push offset _ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv
push ecx
mov byte ptr [edi + 042Ah], al
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
lea ebx, [edi + 0668h]
mov ebp, 011h
loc_6a34d4:
mov eax, dword ptr [ebx]
test eax, eax
je short loc_6a3523
push 0
add eax, 010h
push eax
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
push edx
push eax
push ecx
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], 0
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 010h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 010h]
mov dword ptr [esp + 060h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6a3523:
add ebx, 4
dec ebp
jne short loc_6a34d4
push 0
push 0
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 1
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 2
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 3
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
lea eax, [edi + 06ACh]
pop edi
pop esi
pop ebp
mov ecx, 4
pop ebx
loc_6a3564:
mov word ptr [eax], 0FFFFh
add eax, 020h
dec ecx
jne short loc_6a3564
mov ecx, dword ptr [esp + 048h]
mov dword ptr fs:[0], ecx
add esp, 054h
ret
db 090h,090h
.text ends
end
