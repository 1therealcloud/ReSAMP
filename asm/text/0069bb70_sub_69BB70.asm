.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TaskAllocatorPool:byte
public _sub_69BB70
.text segment byte public use32 'CODE'
_sub_69BB70:
mov eax, dword ptr ds:[_TaskAllocatorPool]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
