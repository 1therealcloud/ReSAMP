.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic:near
extern unk_a9a8b8:byte
public _ZN11CTagManager8GetAlphaEP7CEntity
public loc_49cfa4
public loc_49cfb0
public loc_49cfc0
public loc_49cfc6
.text segment byte public use32 'CODE'
_ZN11CTagManager8GetAlphaEP7CEntity:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_49cfa4
mov dword ptr [esp + 4], eax
jmp near ptr _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic
loc_49cfa4:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
test eax, eax
je short loc_49cfc0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49cfb0:
mov edx, dword ptr [eax*8 + unk_a9a8b8]
dec eax
cmp edx, ecx
je short loc_49cfc6
test eax, eax
jne short loc_49cfb0
loc_49cfc0:
xor eax, eax
mov al, byte ptr [eax + 4]
ret
loc_49cfc6:
lea eax, [eax*8 + _ZN11CTagManager10ms_tagDescE]
mov al, byte ptr [eax + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
