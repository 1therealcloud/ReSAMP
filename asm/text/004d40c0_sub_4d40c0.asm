.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d40c0
public loc_4d40fb
.text segment byte public use32 'CODE'
sub_4d40c0:
mov eax, dword ptr [ecx + 020h]
lea edx, [ecx + 024h]
cmp eax, edx
je short loc_4d40fb
mov edx, dword ptr [esp + 4]
mov edx, dword ptr [edx]
mov dword ptr [eax], edx
mov edx, dword ptr [eax + 8]
push esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
pop esi
ret 4
loc_4d40fb:
xor eax, eax
ret 4
.text ends
end
