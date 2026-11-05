.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _getEnexPool
.text segment byte public use32 'CODE'
_getEnexPool:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
