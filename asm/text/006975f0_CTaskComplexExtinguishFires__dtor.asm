.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTaskComplexExtinguishFires:byte
public CTaskComplexExtinguishFires__dtor
.text segment byte public use32 'CODE'
CTaskComplexExtinguishFires__dtor:
mov dword ptr [ecx], offset __vt__CTaskComplexExtinguishFires
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
