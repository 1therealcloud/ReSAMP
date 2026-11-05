.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleThrowProjectile__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_623030:near
public CTaskSimpleThrowProjectile__clone
public loc_623098
.text segment byte public use32 'CODE'
CTaskSimpleThrowProjectile__clone:
push -1
push offset _eh_handler_623030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_623098
sub esp, 0Ch
lea ecx, [esi + 014h]
mov edi, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr CTaskSimpleThrowProjectile__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret
loc_623098:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
