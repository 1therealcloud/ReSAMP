.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern unk_8e2670:byte
extern unk_c9a65c:byte
public _Z14RwImageDestroyP7RwImage
public loc_80276b
.text segment byte public use32 'CODE'
_Z14RwImageDestroyP7RwImage:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi], 1
je short loc_80276b
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
xor eax, eax
add esp, 4
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esi]
and al, 0FEh
mov dword ptr [esi], eax
loc_80276b:
push esi
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 010h
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
