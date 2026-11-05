.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV25CTaskComplexGoToAttractor:byte
extern _eh_handler_66d130:near
public _ZNK25CTaskComplexGoToAttractor5CloneEv
public loc_66d1c5
.text segment byte public use32 'CODE'
_ZNK25CTaskComplexGoToAttractor5CloneEv:
push -1
push offset _eh_handler_66d130
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
push edi
push 02Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 020h], eax
je short loc_66d1c5
mov ecx, dword ptr [edi + 01Ch]
mov eax, dword ptr [edi + 020h]
mov edx, dword ptr [edi + 0Ch]
push ebx
mov ebx, dword ptr [edi + 028h]
mov dword ptr [esp + 010h], ecx
push ebp
mov ebp, dword ptr [edi + 024h]
mov ecx, esi
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], edx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset _ZTV25CTaskComplexGoToAttractor
add edi, 010h
mov edx, dword ptr [edi]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 024h], ebp
pop ebp
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 020h], ecx
mov eax, esi
pop ebx
loc_66d1c5:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
