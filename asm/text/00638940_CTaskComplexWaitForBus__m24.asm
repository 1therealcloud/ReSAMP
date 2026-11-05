.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleWaitForBus:byte
extern _eh_handler_638940:near
public CTaskComplexWaitForBus__m24
public loc_63899b
.text segment byte public use32 'CODE'
CTaskComplexWaitForBus__m24:
push -1
push offset _eh_handler_638940
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_63899b
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTaskSimpleWaitForBus
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_63899b:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
