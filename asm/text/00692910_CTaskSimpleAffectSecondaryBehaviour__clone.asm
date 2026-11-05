.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleAffectSecondaryBehaviour:byte
extern _eh_handler_692910:near
public CTaskSimpleAffectSecondaryBehaviour__clone
public loc_692943
public loc_692991
.text segment byte public use32 'CODE'
CTaskSimpleAffectSecondaryBehaviour__clone:
push -1
push offset _eh_handler_692910
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 010h]
xor ebx, ebx
cmp ecx, ebx
mov dword ptr [esp + 0Ch], ebx
je short loc_692943
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], eax
loc_692943:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_692991
mov bl, byte ptr [edi + 8]
push ebp
mov ebp, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], ebp
pop ebp
pop edi
mov byte ptr [esi + 8], bl
mov dword ptr [esi], offset __vt__CTaskSimpleAffectSecondaryBehaviour
mov dword ptr [esi + 010h], ecx
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
loc_692991:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
