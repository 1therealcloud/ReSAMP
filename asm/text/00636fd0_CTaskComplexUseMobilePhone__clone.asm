.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskComplexUseMobilePhone:byte
extern _eh_handler_636fd0:near
public CTaskComplexUseMobilePhone__clone
public loc_63703e
.text segment byte public use32 'CODE'
CTaskComplexUseMobilePhone__clone:
push -1
push offset _eh_handler_636fd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_63703e
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset __vt__CTaskComplexUseMobilePhone
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
pop edi
mov byte ptr [esi + 01Ch], bl
mov byte ptr [esi + 01Dh], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_63703e:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
