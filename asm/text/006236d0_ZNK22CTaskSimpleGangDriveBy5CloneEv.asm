.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6236d0:near
public _ZNK22CTaskSimpleGangDriveBy5CloneEv
public loc_62372a
public loc_62372c
.text segment byte public use32 'CODE'
_ZNK22CTaskSimpleGangDriveBy5CloneEv:
push -1
push offset _eh_handler_6236d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 044h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_62372a
xor ecx, ecx
mov cl, byte ptr [esi + 0Ah]
xor edx, edx
mov dl, byte ptr [esi + 012h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 013h]
push edx
mov edx, dword ptr [esi + 020h]
push ecx
push edx
mov edx, dword ptr [esi + 034h]
lea ecx, [esi + 038h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
jmp short loc_62372c
loc_62372a:
xor eax, eax
loc_62372c:
mov cl, byte ptr [esi + 0Eh]
mov byte ptr [eax + 0Eh], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
