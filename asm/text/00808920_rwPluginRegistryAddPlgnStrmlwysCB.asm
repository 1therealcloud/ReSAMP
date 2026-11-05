.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryAddPlgnStrmlwysCB
public loc_80892f
public loc_80893b
public loc_80893f
.text segment byte public use32 'CODE'
__rwPluginRegistryAddPlgnStrmlwysCB:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_80893b
mov ecx, dword ptr [esp + 8]
loc_80892f:
cmp dword ptr [eax + 8], ecx
je short loc_80893f
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_80892f
loc_80893b:
or eax, 0FFFFFFFFh
ret
loc_80893f:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
