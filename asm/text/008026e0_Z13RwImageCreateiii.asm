.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern unk_8e2670:byte
extern unk_c9a65c:byte
public _Z13RwImageCreateiii
public loc_802708
.text segment byte public use32 'CODE'
_Z13RwImageCreateiii:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push esi
push 030018h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor eax, eax
add esp, 8
cmp esi, eax
jne short loc_802708
pop esi
ret
loc_802708:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esp + 010h]
push esi
push offset unk_8e2670
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
