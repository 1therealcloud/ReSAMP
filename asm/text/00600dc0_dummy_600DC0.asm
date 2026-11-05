.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
public dummy_600DC0
.text segment byte public use32 'CODE'
dummy_600DC0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push 0
push edx
add ecx, 4
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
