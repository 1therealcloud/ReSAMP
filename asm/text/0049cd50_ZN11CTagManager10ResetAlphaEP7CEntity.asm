.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict:near
extern unk_a9a8b8:byte
public _ZN11CTagManager10ResetAlphaEP7CEntity
public loc_49cd65
public loc_49cd75
public loc_49cd87
public loc_49cd88
.text segment byte public use32 'CODE'
_ZN11CTagManager10ResetAlphaEP7CEntity:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 018h]
test edx, edx
je short loc_49cd87
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
test eax, eax
push esi
je short loc_49cd75
loc_49cd65:
mov esi, dword ptr [eax*8 + unk_a9a8b8]
dec eax
cmp esi, ecx
je short loc_49cd88
test eax, eax
jne short loc_49cd65
loc_49cd75:
xor eax, eax
movzx ax, byte ptr [eax + 4]
push eax
push edx
call near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
add esp, 8
pop esi
loc_49cd87:
ret
loc_49cd88:
lea eax, [eax*8 + _ZN11CTagManager10ms_tagDescE]
movzx ax, byte ptr [eax + 4]
push eax
push edx
call near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
add esp, 8
pop esi
ret
.text ends
end
