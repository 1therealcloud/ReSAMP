.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetSize:near
extern _cameraTKList:byte
public _RwCameraStreamGetSize
.text segment byte public use32 'CODE'
_RwCameraStreamGetSize:
mov eax, dword ptr [esp + 4]
push eax
push offset _cameraTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
add eax, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
