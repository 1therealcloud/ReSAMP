.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z17Get2DEffectAtomicP7RpClump:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN14CBaseModelInfo20DeleteCollisionModelEv:near
extern _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv:near
extern g2dEffectPluginOffset:byte
public _ZN15CClumpModelInfo14DeleteRwObjectEv
public loc_4c4e9b
public loc_4c4e9d
public loc_4c4ea0
public loc_4c4ed6
public loc_4c4ee4
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo14DeleteRwObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_4c4ee4
push eax
call near ptr _Z17Get2DEffectAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4c4ea0
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_4c4e9b
mov eax, dword ptr [eax]
jmp short loc_4c4e9d
loc_4c4e9b:
xor eax, eax
loc_4c4e9d:
sub byte ptr [esi + 0Dh], al
loc_4c4ea0:
mov edx, dword ptr [esi + 01Ch]
push edx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
mov ecx, esi
mov dword ptr [esi + 01Ch], 0
call near ptr _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 038h]
cmp eax, -1
je short loc_4c4ed6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 038h]
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_4c4ed6:
test byte ptr [esi + 013h], 8
je short loc_4c4ee4
mov ecx, esi
pop esi
jmp near ptr _ZN14CBaseModelInfo20DeleteCollisionModelEv
loc_4c4ee4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
