.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CTaskComplexPartnerShoveC2EPcP4CPedhfi7CVector:near
extern _ZN5CTasknwEj:near
extern _eh_handler_684ed0:near
public _ZNK24CTaskComplexPartnerShove5CloneEv
public loc_684f4b
.text segment byte public use32 'CODE'
_ZNK24CTaskComplexPartnerShove5CloneEv:
push -1
push offset _eh_handler_684ed0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 074h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_684f4b
sub esp, 0Ch
mov edx, esp
lea ecx, [esi + 040h]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
movsx edx, byte ptr [esi + 05Bh]
mov ecx, dword ptr [esi + 03Ch]
push edx
xor edx, edx
mov dl, byte ptr [esi + 058h]
push ecx
mov ecx, dword ptr [esi + 038h]
add esi, 014h
push edx
push ecx
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexPartnerShoveC2EPcP4CPedhfi7CVector
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret
loc_684f4b:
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
