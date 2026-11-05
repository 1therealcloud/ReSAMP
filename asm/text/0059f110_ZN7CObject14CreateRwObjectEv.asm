.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity14CreateRwObjectEv:near
public _ZN7CObject14CreateRwObjectEv
.text segment byte public use32 'CODE'
_ZN7CObject14CreateRwObjectEv:
jmp near ptr _ZN7CEntity14CreateRwObjectEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
