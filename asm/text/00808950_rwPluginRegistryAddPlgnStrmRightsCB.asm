.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryAddPlgnStrmRightsCB
public loc_80895f
public loc_80896b
public loc_80896f
.text segment byte public use32 'CODE'
__rwPluginRegistryAddPlgnStrmRightsCB:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_80896b
mov ecx, dword ptr [esp + 8]
loc_80895f:
cmp dword ptr [eax + 8], ecx
je short loc_80896f
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_80895f
loc_80896b:
or eax, 0FFFFFFFFh
ret
loc_80896f:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 01Ch], ecx
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
