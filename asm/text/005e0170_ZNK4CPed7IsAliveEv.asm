.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK4CPed7IsAliveEv
public loc_5e0186
.text segment byte public use32 'CODE'
_ZNK4CPed7IsAliveEv:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 036h
je short loc_5e0186
cmp eax, 037h
je short loc_5e0186
mov eax, 1
ret
loc_5e0186:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
