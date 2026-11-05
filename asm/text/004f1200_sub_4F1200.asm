.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SuspendThread@4:byte
public _sub_4F1200
.text segment byte public use32 'CODE'
_sub_4F1200:
mov eax, dword ptr [ecx]
push eax
call dword ptr ds:[__imp__SuspendThread@4]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
