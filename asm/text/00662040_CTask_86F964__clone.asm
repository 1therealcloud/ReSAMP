.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleGoToC2EiRK7CVectorf:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86F964:byte
extern _eh_handler_662040:near
public CTask_86F964__clone
public loc_6620b8
.text segment byte public use32 'CODE'
CTask_86F964__clone:
push -1
push offset _eh_handler_662040
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
push edi
push 024h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 024h], eax
je short loc_6620b8
fld dword ptr [edi + 018h]
lea eax, [edi + 0Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edi + 020h]
push ecx
mov dword ptr [esp + 018h], edx
lea edx, [esp + 014h]
fstp dword ptr [esp]
push edx
mov dword ptr [esp + 010h], ecx
push 4
mov ecx, esi
mov dword ptr [esp + 024h], eax
call near ptr _ZN15CTaskSimpleGoToC2EiRK7CVectorf
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi], offset __vt__CTask_86F964
mov eax, esi
loc_6620b8:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
