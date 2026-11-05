.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntityD2Ev:near
extern _ZTV6CDummy:byte
public _ZN6CDummyD2Ev
.text segment byte public use32 'CODE'
_ZN6CDummyD2Ev:
mov dword ptr [ecx], offset _ZTV6CDummy
jmp near ptr _ZN7CEntityD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
