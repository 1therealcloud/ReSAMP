.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
public _sub_617830
.text segment byte public use32 'CODE'
_sub_617830:
mov eax, dword ptr [esp + 4]
push 5
push eax
add ecx, 4
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
