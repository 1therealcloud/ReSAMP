.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13SetModelIndexEj:near
extern _ZN7CEntity21SetModelIndexNoCreateEj:near
extern _ZN7CObject4InitEv:near
extern _ZN9CPhysicalC2Ev:near
extern _ZTV7CObject:byte
extern _eh_handler_5a1d70:near
public _ZN7CObjectC2Eib
public loc_5a1dba
public loc_5a1dc6
.text segment byte public use32 'CODE'
_ZN7CObjectC2Eib:
push -1
push offset _eh_handler_5a1d70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN9CPhysicalC2Ev
mov cl, byte ptr [esp + 01Ch]
xor eax, eax
db 03Ah,0C8h ; cmp cl, al
mov dword ptr [esp + 010h], eax
mov dword ptr [esi], offset _ZTV7CObject
mov dword ptr [esi + 0170h], eax
je short loc_5a1dba
mov eax, dword ptr [esp + 018h]
push eax
mov ecx, esi
call near ptr _ZN7CEntity13SetModelIndexEj
jmp short loc_5a1dc6
loc_5a1dba:
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, esi
call near ptr _ZN7CEntity21SetModelIndexNoCreateEj
loc_5a1dc6:
mov ecx, esi
call near ptr _ZN7CObject4InitEv
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
