.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public sub_4d13d0
public loc_4d13f9
public loc_4d1436
public loc_4d1454
public loc_4d147a
.text segment byte public use32 'CODE'
sub_4d13d0:
push ecx
push esi
mov esi, ecx
test byte ptr [esi + 02Eh], 1
je near ptr loc_4d147a
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 020h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 1
jne short loc_4d13f9
and byte ptr [esi + 02Eh], 0FEh
mov al, 1
pop esi
pop ecx
ret 8
loc_4d13f9:
fld dword ptr [esi + 028h]
fadd dword ptr [esi + 020h]
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
fld dword ptr [esp + 4]
mov dword ptr [esi + 020h], eax
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 1
jne short loc_4d147a
mov ax, word ptr [esi + 02Eh]
mov dl, al
shr dl, 1
test dl, 1
je short loc_4d1436
fld dword ptr [esp + 4]
mov al, 1
fsub dword ptr [ecx + 010h]
fstp dword ptr [esi + 020h]
pop esi
pop ecx
ret 8
loc_4d1436:
mov ecx, dword ptr [ecx + 010h]
mov dl, al
shr dl, 3
test dl, 1
mov dword ptr [esi + 020h], ecx
je short loc_4d1454
or eax, 4
mov word ptr [esi + 02Eh], ax
mov dword ptr [esi + 01Ch], 0C0800000h
loc_4d1454:
cmp dword ptr [esi + 030h], 1
jne short loc_4d147a
mov eax, dword ptr [esi + 038h]
push eax
push esi
mov dword ptr [esi + 030h], 0
call dword ptr [esi + 034h]
add esp, 8
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_4d147a:
mov al, 1
pop esi
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
