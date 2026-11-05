.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryAddPluginStream:near
extern _clumpTKList:byte
public _RpClumpRegisterPluginStream
.text segment byte public use32 'CODE'
_RpClumpRegisterPluginStream:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 8]
push ecx
push edx
push eax
push offset _clumpTKList
call near ptr __rwPluginRegistryAddPluginStream
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
