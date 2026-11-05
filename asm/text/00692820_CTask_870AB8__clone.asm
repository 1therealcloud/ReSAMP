.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_870AB8:byte
extern _eh_handler_692820:near
public CTask_870AB8__clone
public loc_692890
.text segment byte public use32 'CODE'
CTask_870AB8__clone:
push -1
push offset _eh_handler_692820
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_692890
push ebp
mov ebp, dword ptr [edi + 018h]
mov edi, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_870AB8
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 011h], bl
mov dword ptr [esi + 018h], ebp
pop ebp
mov dword ptr [esi + 014h], edi
pop edi
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_692890:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
