.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a8f74
public loc_7a8f94
public loc_7a8f9d
.text segment byte public use32 'CODE'
sub_7a8f74:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 050h]
mov eax, 0FFFFh
and edx, eax
cmp edx, eax
mov eax, dword ptr [ebp + 010h]
jne short loc_7a8f94
and dword ptr [eax], 0
movzx eax, word ptr [ecx + 052h]
jmp short loc_7a8f9d
loc_7a8f94:
mov dword ptr [eax], 1
mov eax, dword ptr [ecx + 8]
loc_7a8f9d:
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], eax
xor eax, eax
pop ebp
ret 0Ch
.text ends
end
