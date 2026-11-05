.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad19GetAnaloguePadRightEv:near
extern _ZN4CPad6GetPadEi:near
extern unk_b7314c:byte
extern unk_b733bc:byte
public _ZN12CMenuManager23CheckFrontEndRightInputEv
public loc_5739b7
public loc_5739f0
public loc_5739f4
.text segment byte public use32 'CODE'
_ZN12CMenuManager23CheckFrontEndRightInputEv:
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733bc], 0
je short loc_5739b7
cmp word ptr ds:[unk_b7314c], 0
je short loc_5739f4
loc_5739b7:
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad19GetAnaloguePadRightEv
test al, al
jne short loc_5739f4
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 016h], 0
je short loc_5739f0
cmp word ptr [eax + 046h], 0
je short loc_5739f4
loc_5739f0:
xor al, al
pop esi
ret
loc_5739f4:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
