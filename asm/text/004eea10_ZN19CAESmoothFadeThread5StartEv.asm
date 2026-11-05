.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ResumeThread@4:byte
public _ZN19CAESmoothFadeThread5StartEv
.text segment byte public use32 'CODE'
_ZN19CAESmoothFadeThread5StartEv:
mov eax, dword ptr [ecx]
push eax
mov byte ptr [ecx + 0809h], 1
call dword ptr ds:[__imp__ResumeThread@4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
