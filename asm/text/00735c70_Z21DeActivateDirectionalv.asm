.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern pDirect:byte
public _Z21DeActivateDirectionalv
.text segment byte public use32 'CODE'
_Z21DeActivateDirectionalv:
mov eax, dword ptr ds:[pDirect]
mov byte ptr [eax + 2], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
