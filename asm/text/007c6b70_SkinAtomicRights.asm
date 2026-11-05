.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineGetPluginOffset:near
extern __rpSkinPipelinesAttach:near
extern unk_c978a8:byte
public _SkinAtomicRights
public loc_7c6ba4
public loc_7c6bbb
public loc_7c6bc0
public loc_7c6bcb
.text segment byte public use32 'CODE'
_SkinAtomicRights:
push edi
mov edi, dword ptr [esp + 8]
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_7c6bcb
mov ecx, dword ptr ds:[unk_c978a8]
cmp dword ptr [ecx + eax*1], 0
je short loc_7c6bcb
push esi
mov esi, dword ptr [esp + 018h]
push 0120h
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c6ba4
cmp esi, 2
je short loc_7c6bbb
loc_7c6ba4:
push 012Eh
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c6bc0
cmp esi, 3
jne short loc_7c6bc0
loc_7c6bbb:
mov esi, 1
loc_7c6bc0:
push esi
push edi
call near ptr __rpSkinPipelinesAttach
add esp, 8
pop esi
loc_7c6bcb:
mov eax, 1
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
