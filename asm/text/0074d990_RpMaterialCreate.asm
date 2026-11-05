.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _defaultSurfaceProperties:byte
extern _materialTKList:byte
extern unk_8d62c0:byte
extern unk_8d62c4:byte
extern unk_c92514:byte
public _RpMaterialCreate
public loc_74d9b8
.text segment byte public use32 'CODE'
_RpMaterialCreate:
push ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c92514]
push esi
push 030007h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
test esi, esi
jne short loc_74d9b8
pop esi
pop ecx
ret
loc_74d9b8:
mov al, 0FFh
mov word ptr [esi + 018h], 1
mov byte ptr [esp + 4], al
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], al
mov byte ptr [esp + 7], al
mov eax, dword ptr [esp + 4]
mov dword ptr [esi], 0
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], 0
mov edx, dword ptr ds:[_defaultSurfaceProperties]
lea ecx, [esi + 0Ch]
push esi
push offset _materialTKList
mov dword ptr [ecx], edx
mov eax, dword ptr ds:[unk_8d62c0]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr ds:[unk_8d62c4]
mov dword ptr [ecx + 8], edx
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
