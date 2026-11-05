.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LightSync:near
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _lightTKList:byte
extern unk_c925d8:byte
public _Z13RpLightCreatei
public loc_75213a
.text segment byte public use32 'CODE'
_Z13RpLightCreatei:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c925d8]
push esi
push 030012h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor ecx, ecx
add esp, 8
cmp esi, ecx
jne short loc_75213a
xor eax, eax
pop esi
ret
loc_75213a:
mov al, byte ptr [esp + 8]
mov byte ptr [esi], 3
mov byte ptr [esi + 1], al
mov eax, 03F800000h
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
lea eax, [esi + 02Ch]
mov byte ptr [esi + 2], cl
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 010h], offset _LightSync
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 028h], ecx
mov byte ptr [esi + 3], 1
mov dword ptr [eax], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 038h], ecx
mov dword ptr [esi + 034h], ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push offset _lightTKList
mov dx, word ptr [ecx + 0Ah]
mov byte ptr [esi + 2], 3
dec dx
mov word ptr [esi + 03Ch], dx
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
ret
.text ends
end
