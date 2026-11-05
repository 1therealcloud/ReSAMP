.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86E01C:byte
extern _eh_handler_636570:near
public CTask_86E01C__clone
public loc_6365cd
.text segment byte public use32 'CODE'
CTask_86E01C__clone:
push -1
push offset _eh_handler_636570
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_6365cd
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_86E01C
mov byte ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6365cd:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
