.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad18GetAnaloguePadDownEv:near
extern _ZN4CPad6GetPadEi:near
extern unk_b73148:byte
extern unk_b733b8:byte
public _ZN12CMenuManager22CheckFrontEndDownInputEv
public loc_5738d7
public loc_573910
public loc_573914
.text segment byte public use32 'CODE'
_ZN12CMenuManager22CheckFrontEndDownInputEv:
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
je short loc_5738d7
cmp word ptr ds:[unk_b73148], 0
je short loc_573914
loc_5738d7:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadDownEv
test al, al
jne short loc_573914
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], 0
je short loc_573910
cmp word ptr [eax + 042h], 0
je short loc_573914
loc_573910:
xor al, al
pop esi
ret
loc_573914:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
