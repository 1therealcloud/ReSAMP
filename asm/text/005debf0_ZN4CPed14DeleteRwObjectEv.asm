.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity14DeleteRwObjectEv:near
public _ZN4CPed14DeleteRwObjectEv
.text segment byte public use32 'CODE'
_ZN4CPed14DeleteRwObjectEv:
jmp near ptr _ZN7CEntity14DeleteRwObjectEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
