.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectD2Ev:near
extern _ZTV15CCutsceneObject:byte
public _ZN15CCutsceneObjectD2Ev
.text segment byte public use32 'CODE'
_ZN15CCutsceneObjectD2Ev:
mov dword ptr [ecx], offset _ZTV15CCutsceneObject
jmp near ptr _ZN7CObjectD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
