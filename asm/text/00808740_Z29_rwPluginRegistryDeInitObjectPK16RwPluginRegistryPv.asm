.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
public loc_808752
public loc_808768
.text segment byte public use32 'CODE'
_Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [ebx + 014h]
test esi, esi
je short loc_808768
push edi
mov edi, dword ptr [esp + 014h]
loc_808752:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push eax
push ecx
push edi
call dword ptr [esi + 024h]
mov esi, dword ptr [esi + 034h]
add esp, 0Ch
test esi, esi
jne short loc_808752
pop edi
loc_808768:
mov eax, ebx
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
