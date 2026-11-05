.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CTaskSimpleCarDrive11GetTaskTypeEv
.text segment byte public use32 'CODE'
_ZNK19CTaskSimpleCarDrive11GetTaskTypeEv:
mov eax, 02C5h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
