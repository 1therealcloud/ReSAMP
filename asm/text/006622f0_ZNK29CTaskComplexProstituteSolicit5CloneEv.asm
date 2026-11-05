.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskComplexProstituteSolicitC2EP4CPed:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6622f0:near
public _ZNK29CTaskComplexProstituteSolicit5CloneEv
public loc_66233e
.text segment byte public use32 'CODE'
_ZNK29CTaskComplexProstituteSolicit5CloneEv:
push -1
push offset _eh_handler_6622f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 030h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66233e
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN29CTaskComplexProstituteSolicitC2EP4CPed
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66233e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
