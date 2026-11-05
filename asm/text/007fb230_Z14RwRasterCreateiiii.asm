.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _rasterTKList:byte
extern unk_c980d8:byte
public _Z14RwRasterCreateiiii
public loc_7fb2b5
public loc_7fb2b9
.text segment byte public use32 'CODE'
_Z14RwRasterCreateiiii:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
push esi
push 030407h
mov edx, dword ptr [ecx + eax*1 + 060h]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor eax, eax
add esp, 8
cmp esi, eax
je short loc_7fb2b5
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [ecx + 058h]
mov dword ptr [esi + 0Ch], edx
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 022h], al
mov dword ptr [esi + 010h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 014h]
push edx
push esi
push eax
mov byte ptr [esi + 021h], al
mov word ptr [esi + 01Ch], ax
mov word ptr [esi + 01Eh], ax
mov dword ptr [esi], esi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
call ecx
add esp, 0Ch
test eax, eax
push esi
jne short loc_7fb2b9
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c980d8]
mov edx, dword ptr [ecx + eax*1 + 060h]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_7fb2b5:
xor eax, eax
pop esi
ret
loc_7fb2b9:
push offset _rasterTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
