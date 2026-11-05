.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15InteriorGroup_c13SetupShopPedsEv:near
extern _ZN15InteriorGroup_c14SetupHousePedsEv:near
extern sub_594bf0:near
extern unk_bb3dc2:byte
public _ZN15InteriorGroup_c9SetupPedsEv
public loc_5968b8
public loc_5968cc
public loc_5968d7
public loc_5968de
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c9SetupPedsEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_5968de
mov al, byte ptr ds:[unk_bb3dc2]
test al, al
je short loc_5968de
mov al, byte ptr [esi + 0Eh]
test al, al
jne short loc_5968b8
call near ptr _ZN15InteriorGroup_c14SetupHousePedsEv
mov byte ptr [esi + 0B9h], 1
pop esi
ret
loc_5968b8:
cmp al, 1
jne short loc_5968cc
mov ecx, esi
call near ptr _ZN15InteriorGroup_c13SetupShopPedsEv
mov byte ptr [esi + 0B9h], 1
pop esi
ret
loc_5968cc:
cmp al, 2
jne short loc_5968d7
mov ecx, esi
call near ptr sub_594bf0
loc_5968d7:
mov byte ptr [esi + 0B9h], 1
loc_5968de:
pop esi
ret
.text ends
end
