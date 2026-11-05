.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplex_870520__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67c480:near
public CTaskComplex_870520__clone
public loc_67c4f0
.text segment byte public use32 'CODE'
CTaskComplex_870520__clone:
push -1
push offset _eh_handler_67c480
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 024h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_67c4f0
xor edx, edx
mov dl, byte ptr [esi + 021h]
xor ecx, ecx
mov cl, dl
shr cl, 4
shr dl, 3
and ecx, 0FFFFFF01h
push ecx
movzx ecx, byte ptr [esi + 020h]
and edx, 0FFFFFF01h
push edx
lea edx, [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplex_870520__ctor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_67c4f0:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
