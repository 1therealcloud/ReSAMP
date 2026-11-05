.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV24CTaskComplexKillCriminal:byte
extern _eh_handler_68be70:near
public _ZN24CTaskComplexKillCriminalC2EP4CPedb
public loc_68befd
public loc_68beff
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminalC2EP4CPedb:
push -1
push offset _eh_handler_68be70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 020h]
mov al, byte ptr [esp + 024h]
xor ebx, ebx
cmp ecx, ebx
lea edi, [esi + 0Ch]
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi], offset _ZTV24CTaskComplexKillCriminal
mov dword ptr [edi], ecx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], 040400000h
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], bl
mov byte ptr [esi + 01Ah], bl
mov byte ptr [esi + 01Eh], bl
je short loc_68beff
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_68befd
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 0598h]
cmp eax, 6
je short loc_68befd
cmp eax, 012h
je short loc_68befd
cmp eax, 013h
je short loc_68befd
cmp eax, 018h
jge short loc_68befd
cmp byte ptr [ecx + 0484h], 2
je short loc_68befd
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp short loc_68beff
loc_68befd:
mov dword ptr [edi], ebx
loc_68beff:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
