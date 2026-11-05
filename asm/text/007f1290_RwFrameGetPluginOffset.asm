.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetPluginOffset:near
extern _frameTKList:byte
public _RwFrameGetPluginOffset
.text segment byte public use32 'CODE'
_RwFrameGetPluginOffset:
mov eax, dword ptr [esp + 4]
push eax
push offset _frameTKList
call near ptr __rwPluginRegistryGetPluginOffset
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
