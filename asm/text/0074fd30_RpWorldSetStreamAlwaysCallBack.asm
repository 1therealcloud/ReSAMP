.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryAddPlgnStrmlwysCB:near
extern _worldTKList:byte
public _RpWorldSetStreamAlwaysCallBack
.text segment byte public use32 'CODE'
_RpWorldSetStreamAlwaysCallBack:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
push offset _worldTKList
call near ptr __rwPluginRegistryAddPlgnStrmlwysCB
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
