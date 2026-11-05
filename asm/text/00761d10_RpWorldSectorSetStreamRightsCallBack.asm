.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryAddPlgnStrmRightsCB:near
extern _sectorTKList:byte
public _RpWorldSectorSetStreamRightsCallBack
.text segment byte public use32 'CODE'
_RpWorldSectorSetStreamRightsCallBack:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryAddPlgnStrmRightsCB
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
