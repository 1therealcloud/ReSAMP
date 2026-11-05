.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummyD2Ev:near
extern _ZTV12CDummyObject:byte
public _ZN12CDummyObjectD2Ev
.text segment byte public use32 'CODE'
_ZN12CDummyObjectD2Ev:
mov dword ptr [ecx], offset _ZTV12CDummyObject
jmp near ptr _ZN6CDummyD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
