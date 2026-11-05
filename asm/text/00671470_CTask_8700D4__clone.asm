.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700D4__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_671470:near
extern unk_86fcb0:byte
public CTask_8700D4__clone
public loc_6714db
.text segment byte public use32 'CODE'
CTask_8700D4__clone:
push -1
push offset _eh_handler_671470
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 038h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6714db
mov ecx, dword ptr ds:[unk_86fcb0]
xor edx, edx
mov dl, byte ptr [esi + 024h]
push ecx
mov ecx, dword ptr [esi + 034h]
and edx, 0FFFFFF01h
push edx
xor edx, edx
mov dl, byte ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_8700D4__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6714db:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
