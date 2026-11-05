.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad18GetAnaloguePadLeftEv:near
extern _ZN4CPad6GetPadEi:near
extern unk_b7314a:byte
extern unk_b733ba:byte
public _ZN12CMenuManager22CheckFrontEndLeftInputEv
public loc_573947
public loc_573980
public loc_573984
.text segment byte public use32 'CODE'
_ZN12CMenuManager22CheckFrontEndLeftInputEv:
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ba], 0
je short loc_573947
cmp word ptr ds:[unk_b7314a], 0
je short loc_573984
loc_573947:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadLeftEv
test al, al
jne short loc_573984
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 014h], 0
je short loc_573980
cmp word ptr [eax + 044h], 0
je short loc_573984
loc_573980:
xor al, al
pop esi
ret
loc_573984:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
