.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwPluginRegistryAddPluginStream
public loc_8088ef
public loc_8088fb
public loc_8088ff
.text segment byte public use32 'CODE'
__rwPluginRegistryAddPluginStream:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_8088fb
mov ecx, dword ptr [esp + 8]
loc_8088ef:
cmp dword ptr [eax + 8], ecx
je short loc_8088ff
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_8088ef
loc_8088fb:
or eax, 0FFFFFFFFh
ret
loc_8088ff:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 014h], ecx
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
