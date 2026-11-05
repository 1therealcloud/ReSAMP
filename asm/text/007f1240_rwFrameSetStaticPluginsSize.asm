.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistrySetStaticPluginsSize:near
extern _frameTKList:byte
public __rwFrameSetStaticPluginsSize
.text segment byte public use32 'CODE'
__rwFrameSetStaticPluginsSize:
mov eax, dword ptr [esp + 4]
add eax, 3
and al, 0FCh
push eax
push offset _frameTKList
call near ptr __rwPluginRegistrySetStaticPluginsSize
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
