.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern pDirect:byte
public _Z19ActivateDirectionalv
.text segment byte public use32 'CODE'
_Z19ActivateDirectionalv:
mov eax, dword ptr ds:[pDirect]
mov byte ptr [eax + 2], 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
