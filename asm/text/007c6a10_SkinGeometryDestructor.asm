.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rpSkinDeinitialize:near
extern __rpSkinSplitDataDestroy:near
extern unk_c978a8:byte
extern unk_c978b8:byte
public _SkinGeometryDestructor
public loc_7c6a42
public loc_7c6a6b
.text segment byte public use32 'CODE'
_SkinGeometryDestructor:
mov eax, dword ptr ds:[unk_c978a8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [eax + edi*1]
test esi, esi
je short loc_7c6a6b
push edi
call near ptr __rpSkinDeinitialize
mov eax, dword ptr [esi + 03Ch]
add esp, 4
test eax, eax
je short loc_7c6a42
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_7c6a42:
push esi
call near ptr __rpSkinSplitDataDestroy
mov edx, dword ptr ds:[unk_c978b8]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edx
call dword ptr [eax + 0148h]
mov ecx, dword ptr ds:[unk_c978a8]
add esp, 0Ch
mov dword ptr [ecx + edi*1], 0
loc_7c6a6b:
mov eax, edi
pop edi
pop esi
ret
.text ends
end
