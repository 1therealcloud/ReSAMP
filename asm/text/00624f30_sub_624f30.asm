.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern dummy_4CEB70:near
extern fZero:byte
extern sub_608f00:near
extern sub_61c3d0:near
extern sub_61c420:near
extern sub_61e8e0:near
extern unk_85b320:byte
extern unk_c17730:byte
public sub_624f30
public loc_624f58
public loc_624f92
public loc_624fa8
public loc_624fbe
public loc_624fe3
public loc_624ff1
public loc_625000
public loc_62500f
public loc_62501a
public loc_62502d
public loc_62503a
public loc_625068
public loc_62507d
public loc_6250c4
public loc_6250e3
public loc_6250f6
public loc_625115
public loc_62514a
public loc_62515f
public loc_625196
public loc_6251ab
public loc_6251ba
public loc_625205
public loc_62520c
public loc_625211
public loc_62521d
public loc_625227
public loc_625230
.text segment byte public use32 'CODE'
sub_624f30:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 046Ch]
xor ebp, ebp
test eax, 04000000h
mov esi, ecx
je short loc_624f58
mov ecx, dword ptr [edi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ebp, eax
loc_624f58:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_624fa8
cmp byte ptr [esi + 0Fh], 7
jne short loc_624f92
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[unk_85b320]
fnstsw ax
test ah, 041h
jne short loc_624f92
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_624f92
cmp byte ptr [esi + 010h], 4
jge short loc_624f92
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_624f92:
mov ecx, dword ptr [esi + 02Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 02Ch], 0
loc_624fa8:
mov bl, byte ptr [esi + 0Fh]
movsx eax, bl
cmp eax, 7
db 0Fh,087h,066h,02h,00h,00h ; ja 0x62521d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x625230]
dd offset loc_625230
loc_624fbe:
cmp bl, 1
jne short loc_62501a
fld dword ptr [esi + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_624fe3
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_624ff1
loc_624fe3:
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 5
test cl, 1
je short loc_625000
loc_624ff1:
test ebp, ebp
je short loc_62502d
mov ecx, ebp
call near ptr sub_61c3d0
test al, al
je short loc_62502d
loc_625000:
mov al, byte ptr [esi + 010h]
cmp al, 2
je short loc_62500f
cmp al, 3
jne near ptr loc_625227
loc_62500f:
pop edi
mov byte ptr [esi + 010h], 1
pop esi
pop ebp
pop ebx
ret 4
loc_62501a:
test ebp, ebp
je short loc_62502d
mov ecx, ebp
call near ptr sub_61c420
test al, al
jne near ptr loc_625227
loc_62502d:
cmp bl, 3
jne short loc_62503a
mov dx, word ptr [esi + 034h]
mov word ptr [esi + 036h], dx
loc_62503a:
test dword ptr [edi + 046Ch], 04000000h
je short loc_625068
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Dh
test cl, 1
je short loc_625068
mov eax, dword ptr [eax + 01Ch]
mov edx, dword ptr [edi + 018h]
push 041000000h
push 0E1h
push eax
push edx
jmp short loc_62507d
loc_625068:
mov eax, dword ptr [esi + 030h]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [edi + 018h]
push 041000000h
push 0E0h
push eax
push ecx
loc_62507d:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 02Ch], eax
mov al, byte ptr [esi + 010h]
add esp, 010h
cmp al, 4
jne short loc_6250c4
mov ecx, dword ptr [esi + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 0Eh
test dl, 1
je short loc_6250c4
mov eax, dword ptr [edi + 046Ch]
shr eax, 01Ah
and eax, 0FFFFFF01h
push eax
call near ptr sub_608f00
push ecx
mov ecx, dword ptr [esi + 02Ch]
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [esi + 02Ch]
and byte ptr [eax + 02Eh], 0FEh
loc_6250c4:
mov ecx, dword ptr [esi + 02Ch]
push esi
push offset _ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov cl, byte ptr [esi + 0Fh]
pop edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 0
pop esi
pop ebp
pop ebx
ret 4
loc_6250e3:
test ebp, ebp
je short loc_6250f6
mov ecx, ebp
call near ptr sub_61c420
test al, al
jne near ptr loc_625227
loc_6250f6:
cmp byte ptr [esi + 010h], 4
je short loc_625115
mov ecx, dword ptr [esi + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 0Bh
test dl, 1
mov eax, 0
setne al
inc eax
mov word ptr [esi + 036h], ax
loc_625115:
cmp word ptr [esi + 036h], 0
jle short loc_625196
test dword ptr [edi + 046Ch], 04000000h
je short loc_62514a
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Dh
test cl, 1
je short loc_62514a
mov eax, dword ptr [eax + 01Ch]
mov edx, dword ptr [edi + 018h]
push 041000000h
push 0E3h
push eax
push edx
jmp short loc_62515f
loc_62514a:
mov eax, dword ptr [esi + 030h]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [edi + 018h]
push 041000000h
push 0E2h
push eax
push ecx
loc_62515f:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push 0
mov ecx, eax
mov dword ptr [esi + 02Ch], eax
call near ptr dummy_4CEB70
mov ecx, dword ptr [esi + 02Ch]
push esi
push offset _ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov cl, byte ptr [esi + 0Fh]
dec word ptr [esi + 036h]
pop edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 0
pop esi
pop ebp
pop ebx
ret 4
loc_625196:
mov byte ptr [esi + 0Fh], 0
mov cl, byte ptr [esi + 0Fh]
pop edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 0
pop esi
pop ebp
pop ebx
ret 4
loc_6251ab:
test ebp, ebp
je short loc_6251ba
mov ecx, ebp
call near ptr sub_61c3d0
test al, al
jne short loc_625227
loc_6251ba:
mov eax, dword ptr [edi + 046Ch]
mov edx, dword ptr ds:[unk_c17730]
shr eax, 01Ah
and eax, 1
or eax, 0D6h
push 041000000h
push eax
mov eax, dword ptr [edi + 018h]
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN17CTaskSimpleUseGun15FinishGunAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 02Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov cl, byte ptr [esi + 0Fh]
pop edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 0
pop esi
pop ebp
pop ebx
ret 4
loc_625205:
push 040800000h
jmp short loc_625211
loc_62520c:
push 041000000h
loc_625211:
mov ecx, esi
push edi
call near ptr sub_61e8e0
mov byte ptr [esi + 8], 1
loc_62521d:
mov cl, byte ptr [esi + 0Fh]
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 0Fh], 0
loc_625227:
pop edi
pop esi
pop ebp
pop ebx
ret 4
mov edi, edi
loc_625230:
dd offset loc_625205
dd offset loc_624fbe
dd offset loc_624fbe
dd offset loc_624fbe
dd offset loc_6250e3
dd offset loc_6251ab
dd offset loc_625205
dd offset loc_62520c
.text ends
end
