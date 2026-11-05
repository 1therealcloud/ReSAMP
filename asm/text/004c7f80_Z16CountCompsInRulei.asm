.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z16CountCompsInRulei
public loc_4c7f90
public loc_4c7f9b
public loc_4c7fa2
.text segment byte public use32 'CODE'
_Z16CountCompsInRulei:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
je short loc_4c7fa2
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c7f90:
mov edx, ecx
and edx, 0Fh
cmp dl, 0Fh
je short loc_4c7f9b
inc eax
loc_4c7f9b:
sar ecx, 4
test ecx, ecx
jne short loc_4c7f90
loc_4c7fa2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
