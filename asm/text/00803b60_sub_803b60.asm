.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetPluginOffset:near
extern unk_8e2670:byte
public sub_803b60
.text segment byte public use32 'CODE'
sub_803b60:
mov eax, dword ptr [esp + 4]
push eax
push offset unk_8e2670
call near ptr __rwPluginRegistryGetPluginOffset
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
