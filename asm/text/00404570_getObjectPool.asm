.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
public _getObjectPool
.text segment byte public use32 'CODE'
_getObjectPool:
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
