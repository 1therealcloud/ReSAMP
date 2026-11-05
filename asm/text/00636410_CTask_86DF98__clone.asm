.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DF98:byte
extern _eh_handler_636410:near
public CTask_86DF98__clone
public loc_63646e
.text segment byte public use32 'CODE'
CTask_86DF98__clone:
push -1
push offset _eh_handler_636410
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 014h], ebx
je short loc_63646e
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset __vt__CTask_86DF98
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63646e:
mov ecx, dword ptr [esp + 0Ch]
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
