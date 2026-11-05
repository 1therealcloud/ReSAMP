.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatFXMaterialDataClean:near
extern _RwEngineInstance:byte
extern unk_c9ab74:byte
extern unk_c9ab80:byte
public _MatFXMaterialDestructor
public loc_810c9b
.text segment byte public use32 'CODE'
_MatFXMaterialDestructor:
mov eax, dword ptr ds:[unk_c9ab74]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [eax + edi*1]
test esi, esi
je short loc_810c9b
push esi
call near ptr _MatFXMaterialDataClean
mov ecx, dword ptr ds:[unk_c9ab80]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
mov eax, dword ptr ds:[unk_c9ab74]
add esp, 0Ch
mov dword ptr [eax + edi*1], 0
loc_810c9b:
mov eax, edi
pop edi
pop esi
ret
.text ends
end
