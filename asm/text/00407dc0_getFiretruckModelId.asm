.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _firetruckModelsByTown:byte
public _getFiretruckModelId
.text segment byte public use32 'CODE'
_getFiretruckModelId:
mov eax, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
mov eax, dword ptr [eax*4 + _firetruckModelsByTown]
ret
db 090h,090h,090h
.text ends
end
