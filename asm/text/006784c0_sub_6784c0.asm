.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern sub_4d6a70:near
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_87039c:byte
extern unk_8703a0:byte
public sub_6784c0
public loc_6784ee
public loc_67851e
public loc_678522
public loc_678532
public loc_678596
public loc_6785ad
public loc_678619
public loc_678627
public loc_67868c
public loc_67869a
.text segment byte public use32 'CODE'
sub_6784c0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ebx, 1
je near ptr loc_678619
mov eax, dword ptr [esi + 0470h]
test al, 010h
jne short loc_6784ee
test eax, eax
jns near ptr loc_678619
loc_6784ee:
test byte ptr [esi + 046Ch], bl
jne near ptr loc_678619
mov eax, dword ptr [esi + 018h]
push 010h
push eax
call near ptr sub_4d6a70
mov ebp, eax
add esp, 8
test ebp, ebp
je short loc_678522
mov ax, word ptr [ebp + 02Ch]
db 066h,03Dh,07Ch,00h ; cmp ax, 0x7c
je short loc_67851e
db 066h,03Dh,07Dh,00h ; cmp ax, 0x7d
jne short loc_678522
loc_67851e:
mov edi, ebp
jmp short loc_678532
loc_678522:
mov ecx, dword ptr [esi + 018h]
push 07Ch
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov edi, eax
loc_678532:
test edi, edi
jne short loc_6785ad
mov edx, dword ptr [esi + 018h]
push 07Dh
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edi, eax
add esp, 8
test edi, edi
jne short loc_6785ad
test ebp, ebp
je near ptr loc_67869a
fld dword ptr [ebp + 020h]
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858c98]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_67869a
xor ecx, ecx
mov cx, word ptr [ebp + 02Eh]
push 041000000h
shr ecx, 0Bh
db 084h,0CBh ; test bl, cl
je short loc_678596
mov edx, dword ptr [esi + 018h]
push 07Dh
push edi
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_678596:
mov eax, dword ptr [esi + 018h]
push 07Ch
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_6785ad:
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne near ptr loc_67869a
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_67869a
fld dword ptr [edi + 020h]
fcomp dword ptr ds:[unk_8703a0]
fnstsw ax
test ah, 041h
jne near ptr loc_67869a
fld dword ptr [edi + 028h]
fsubr dword ptr [edi + 020h]
fcomp dword ptr ds:[unk_8703a0]
fnstsw ax
test ah, 041h
jp near ptr loc_67869a
mov ecx, dword ptr ds:[unk_87039c]
push ecx
mov ecx, edi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
or word ptr [edi + 02Eh], bx
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_678619:
mov eax, dword ptr [esi + 0470h]
test al, 010h
jne short loc_678627
test eax, eax
jns short loc_67869a
loc_678627:
test byte ptr [esi + 046Ch], bl
je short loc_67869a
mov edx, dword ptr [esi + 046Ch]
shr edx, 1
db 084h,0D3h ; test bl, dl
jne short loc_67869a
mov eax, dword ptr [esi + 018h]
push 07Ch
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_67868c
mov ecx, dword ptr [esi + 018h]
push 07Dh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_67868c
mov edx, dword ptr [esi + 018h]
push 010h
push edx
call near ptr sub_4d6a70
add esp, 8
test eax, eax
je short loc_67869a
test byte ptr [eax + 02Eh], bl
jne short loc_67869a
mov eax, dword ptr [esi + 0470h]
pop edi
and eax, 0FFFFFFEFh
mov dword ptr [esi + 0470h], eax
pop esi
pop ebp
pop ebx
ret 4
loc_67868c:
and dword ptr [esi + 0470h], 0FFFFFFEFh
mov dword ptr [eax + 024h], 040400000h
loc_67869a:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
