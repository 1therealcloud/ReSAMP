.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ResumeThread:byte
public _sub_4F1210
.text segment byte public use32 'CODE'
_sub_4F1210:
mov eax, dword ptr [ecx]
push eax
call dword ptr ds:[__imp_ResumeThread]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
