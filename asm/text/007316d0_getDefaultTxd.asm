.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _defaultTxds:byte
public _getDefaultTxd
.text segment byte public use32 'CODE'
_getDefaultTxd:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax*2 + _defaultTxds]
ret
db 090h,090h,090h
.text ends
end
