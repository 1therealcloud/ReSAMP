.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle6RenderEv:near
public _ZN6CTrain6RenderEv
.text segment byte public use32 'CODE'
_ZN6CTrain6RenderEv:
jmp near ptr _ZN8CVehicle6RenderEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
