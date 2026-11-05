.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CPtrList13CountElementsEv
public loc_5521b8
public loc_5521c0
.text segment byte public use32 'CODE'
_ZN8CPtrList13CountElementsEv:
mov ecx, dword ptr [ecx]
xor eax, eax
test ecx, ecx
je short loc_5521c0
loc_5521b8:
mov ecx, dword ptr [ecx + 4]
inc eax
test ecx, ecx
jne short loc_5521b8
loc_5521c0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
