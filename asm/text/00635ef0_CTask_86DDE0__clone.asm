.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DDE0:byte
extern _eh_handler_635ef0:near
public CTask_86DDE0__clone
public loc_635f6f
.text segment byte public use32 'CODE'
CTask_86DDE0__clone:
push -1
push offset _eh_handler_635ef0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 028h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_635f6f
push ebp
mov ebp, dword ptr [edi + 0Ch]
mov edi, dword ptr [edi + 8]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 020h]
mov dword ptr [esi + 0Ch], ebp
pop ebp
and al, 0FCh
mov dword ptr [esi + 8], edi
mov byte ptr [esi + 020h], al
pop edi
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 018h], 040800000h
mov dword ptr [esi], offset __vt__CTask_86DDE0
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_635f6f:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
