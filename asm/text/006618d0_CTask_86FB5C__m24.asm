.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6618d0:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86FB5C__m24
public loc_66193b
.text segment byte public use32 'CODE'
CTask_86FB5C__m24:
push -1
push offset _eh_handler_6618d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov dword ptr [ecx + 010h], 0
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_66193b
mov eax, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push eax
push ecx
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_66193b:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
