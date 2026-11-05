.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldGetSectorRenderCallBack
.text segment byte public use32 'CODE'
_RpWorldGetSectorRenderCallBack:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 068h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
