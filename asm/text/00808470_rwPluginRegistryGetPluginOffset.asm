.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryGetPluginOffset
public loc_80847f
public loc_80848b
public loc_80848f
.text segment byte public use32 'CODE'
__rwPluginRegistryGetPluginOffset:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_80848b
mov ecx, dword ptr [esp + 8]
loc_80847f:
cmp dword ptr [eax + 8], ecx
je short loc_80848f
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_80847f
loc_80848b:
or eax, 0FFFFFFFFh
ret
loc_80848f:
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
