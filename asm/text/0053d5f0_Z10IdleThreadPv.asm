.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z10IdleThreadPv
.text segment byte public use32 'CODE'
_Z10IdleThreadPv:
jmp short _Z10IdleThreadPv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
