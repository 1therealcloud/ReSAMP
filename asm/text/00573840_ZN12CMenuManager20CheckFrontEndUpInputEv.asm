.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad16GetAnaloguePadUpEv:near
extern _ZN4CPad6GetPadEi:near
extern unk_b73146:byte
extern unk_b733b6:byte
public _ZN12CMenuManager20CheckFrontEndUpInputEv
public loc_573867
public loc_5738a0
public loc_5738a4
.text segment byte public use32 'CODE'
_ZN12CMenuManager20CheckFrontEndUpInputEv:
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b6], 0
je short loc_573867
cmp word ptr ds:[unk_b73146], 0
je short loc_5738a4
loc_573867:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad16GetAnaloguePadUpEv
test al, al
jne short loc_5738a4
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010h], 0
je short loc_5738a0
cmp word ptr [eax + 040h], 0
je short loc_5738a4
loc_5738a0:
xor al, al
pop esi
ret
loc_5738a4:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
