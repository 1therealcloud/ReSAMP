.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMatrixLinkList11GetNumUsed1Ev
public loc_54eb40
public loc_54eb48
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkList11GetNumUsed1Ev:
mov edx, dword ptr [ecx + 050h]
add ecx, 054h
xor eax, eax
cmp edx, ecx
je short loc_54eb48
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_54eb40:
mov edx, dword ptr [edx + 050h]
inc eax
cmp edx, ecx
jne short loc_54eb40
loc_54eb48:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
