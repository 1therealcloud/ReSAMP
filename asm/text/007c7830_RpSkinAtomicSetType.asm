.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineGetPluginOffset:near
extern __rpSkinPipelinesAttach:near
public _RpSkinAtomicSetType
public loc_7c784c
public loc_7c7863
public loc_7c7868
.text segment byte public use32 'CODE'
_RpSkinAtomicSetType:
push esi
mov esi, dword ptr [esp + 0Ch]
push 0120h
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c784c
cmp esi, 2
je short loc_7c7863
loc_7c784c:
push 012Eh
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
jne short loc_7c7868
cmp esi, 3
jne short loc_7c7868
loc_7c7863:
mov esi, 1
loc_7c7868:
mov eax, dword ptr [esp + 8]
push esi
push eax
call near ptr __rpSkinPipelinesAttach
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
