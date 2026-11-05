.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8701E8:byte
extern _eh_handler_675010:near
public CTask_8701E8__clone
public loc_67507a
.text segment byte public use32 'CODE'
CTask_8701E8__clone:
push -1
push offset _eh_handler_675010
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_67507a
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi], offset __vt__CTask_8701E8
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_67507a:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
