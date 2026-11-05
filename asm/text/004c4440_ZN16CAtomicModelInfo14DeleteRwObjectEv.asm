.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv:near
extern g2dEffectPluginOffset:byte
public _ZN16CAtomicModelInfo14DeleteRwObjectEv
public loc_4c445e
public loc_4c4460
public loc_4c44a6
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo14DeleteRwObjectEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_4c44a6
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov ecx, dword ptr [edx + ecx*1]
test ecx, ecx
je short loc_4c445e
mov ecx, dword ptr [ecx]
jmp short loc_4c4460
loc_4c445e:
xor ecx, ecx
loc_4c4460:
mov dl, byte ptr [esi + 0Dh]
push edi
sub dl, cl
mov byte ptr [esi + 0Dh], dl
mov edi, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
mov ecx, esi
mov dword ptr [esi + 01Ch], 0
call near ptr _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 038h]
cmp eax, -1
pop edi
je short loc_4c44a6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 038h]
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_4c44a6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
