.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4EE9F0
public loc_4eea00
.text segment byte public use32 'CODE'
_sub_4EE9F0:
lea eax, [ecx + 8]
mov ecx, 040h
xor edx, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4eea00:
mov dword ptr [eax + 018h], edx
mov dword ptr [eax], edx
add eax, 020h
dec ecx
jne short loc_4eea00
ret
db 090h,090h,090h,090h
.text ends
end
