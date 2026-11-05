.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFire10InitialiseEv:near
public CFire__constructor
.text segment byte public use32 'CODE'
CFire__constructor:
call near ptr _ZN5CFire10InitialiseEv
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
