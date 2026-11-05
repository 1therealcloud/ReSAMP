.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern fOne:byte
extern fZero:byte
public sub_4d1490
public loc_4d14df
public loc_4d14f6
public loc_4d1525
public loc_4d152a
public loc_4d1538
public loc_4d1566
.text segment byte public use32 'CODE'
sub_4d1490:
fld dword ptr [esp + 4]
push esi
mov esi, ecx
fmul dword ptr [esi + 01Ch]
fadd dword ptr [esi + 018h]
fst dword ptr [esi + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_4d1538
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d1538
fld dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], 0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d14df
mov dword ptr [esi + 01Ch], 0
loc_4d14df:
mov al, byte ptr [esi + 02Eh]
shr al, 2
test al, 1
je short loc_4d1538
mov eax, dword ptr [esi + 030h]
cmp eax, 2
je short loc_4d14f6
cmp eax, 1
jne short loc_4d152a
loc_4d14f6:
mov ecx, dword ptr [esi + 038h]
push ecx
push esi
call dword ptr [esi + 034h]
mov eax, dword ptr [esi + 030h]
add esp, 8
cmp eax, 2
push 0
mov ecx, esi
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
jne short loc_4d1525
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
xor al, al
pop esi
ret 4
loc_4d1525:
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_4d152a:
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
xor al, al
pop esi
ret 4
loc_4d1538:
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_4d1566
fld dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], 03F800000h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4d1566
mov dword ptr [esi + 01Ch], 0
loc_4d1566:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
