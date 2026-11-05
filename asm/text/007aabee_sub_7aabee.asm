.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7aabee
public loc_7aabfa
.text segment byte public use32 'CODE'
sub_7aabee:
cmp dword ptr [ecx + 0ECh], 0
jne short loc_7aabfa
xor eax, eax
ret
loc_7aabfa:
mov eax, dword ptr [ecx + 014Ch]
add eax, dword ptr [ecx + 0148h]
add eax, dword ptr [ecx + 0128h]
ret
.text ends
end
