.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__WaitForSingleObject@8:byte
public dummy_4EEA40
.text segment byte public use32 'CODE'
dummy_4EEA40:
mov eax, dword ptr [ecx]
push -1
push eax
call dword ptr ds:[__imp__WaitForSingleObject@8]
ret
db 090h,090h,090h,090h
.text ends
end
