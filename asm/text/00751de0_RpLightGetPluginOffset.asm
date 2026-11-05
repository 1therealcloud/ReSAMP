.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetPluginOffset:near
extern _lightTKList:byte
public _RpLightGetPluginOffset
.text segment byte public use32 'CODE'
_RpLightGetPluginOffset:
mov eax, dword ptr [esp + 4]
push eax
push offset _lightTKList
call near ptr __rwPluginRegistryGetPluginOffset
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
