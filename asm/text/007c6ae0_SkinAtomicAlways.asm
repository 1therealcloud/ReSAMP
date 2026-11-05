.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetPluginOffset:near
extern _RwEngineGetPluginOffset:near
extern __rpSkinPipelinesAttach:near
extern unk_c978a8:byte
public _SkinAtomicAlways
public loc_7c6b16
public loc_7c6b40
public loc_7c6b57
public loc_7c6b5c
public loc_7c6b66
.text segment byte public use32 'CODE'
_SkinAtomicAlways:
push esi
push edi
push 0120h
mov esi, 1
call near ptr _RwEngineGetPluginOffset
mov edi, dword ptr [esp + 010h]
add esp, 4
cmp eax, -1
je short loc_7c6b16
push 0120h
call near ptr _RpAtomicGetPluginOffset
mov cl, byte ptr [eax + edi*1]
add esp, 4
test cl, cl
je short loc_7c6b16
mov esi, 2
loc_7c6b16:
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_7c6b66
mov ecx, dword ptr ds:[unk_c978a8]
cmp dword ptr [ecx + eax*1], 0
je short loc_7c6b66
push 0120h
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c6b40
cmp esi, 2
je short loc_7c6b57
loc_7c6b40:
push 012Eh
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c6b5c
cmp esi, 3
jne short loc_7c6b5c
loc_7c6b57:
mov esi, 1
loc_7c6b5c:
push esi
push edi
call near ptr __rpSkinPipelinesAttach
add esp, 8
loc_7c6b66:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
