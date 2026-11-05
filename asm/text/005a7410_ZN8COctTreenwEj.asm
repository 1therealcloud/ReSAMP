.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CPoolI8COctTreeS0_E3NewEv:near
extern octTreePool:byte
public _ZN8COctTreenwEj
.text segment byte public use32 'CODE'
_ZN8COctTreenwEj:
mov ecx, offset octTreePool
jmp near ptr _ZN5CPoolI8COctTreeS0_E3NewEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
