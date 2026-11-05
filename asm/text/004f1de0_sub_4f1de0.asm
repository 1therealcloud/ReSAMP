.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f1de0
public loc_4f1e0e
.text segment byte public use32 'CODE'
sub_4f1de0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 060070h]
test ecx, ecx
je short loc_4f1e0e
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 018h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 060070h], 0
mov dword ptr [esi + 060070h], ecx
xor eax, eax
pop esi
ret 4
loc_4f1e0e:
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 060070h], edx
xor eax, eax
pop esi
ret 4
db 090h,090h
.text ends
end
