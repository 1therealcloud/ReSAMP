.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:near
extern _ZN5CTasknwEj:near
extern _eh_handler_622f20:near
public _ZNK17CTaskSimpleUseGun5CloneEv
public loc_622f9b
.text segment byte public use32 'CODE'
_ZNK17CTaskSimpleUseGun5CloneEv:
push -1
push offset _eh_handler_622f20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_622f9b
xor ecx, ecx
mov cl, byte ptr [esi + 03Bh]
xor edx, edx
mov dx, word ptr [esi + 034h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push edx
lea edx, [esi + 020h]
mov edi, dword ptr [edx]
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 01Ch]
push ecx
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret
loc_622f9b:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h
.text ends
end
