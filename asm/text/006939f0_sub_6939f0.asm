.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern fZero:byte
extern unk_870a90:byte
public sub_6939f0
public loc_693a1e
public loc_693a2e
public loc_693a51
public loc_693a5d
public loc_693a79
public loc_693aa7
public loc_693ad0
public loc_693ad3
public loc_693aea
public loc_693af4
public loc_693b22
public loc_693b4b
public loc_693b52
public loc_693b69
public loc_693b77
.text segment byte public use32 'CODE'
sub_6939f0:
push esi
mov esi, ecx
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_693a79
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_693a2e
mov ax, word ptr [ecx + 02Ch]
db 066h,03Dh,038h,00h ; cmp ax, 0x38
je short loc_693a1e
db 066h,03Dh,03Ah,00h ; cmp ax, 0x3a
jne near ptr loc_693b77
loc_693a1e:
test ecx, ecx
je short loc_693a2e
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_693a2e:
fld dword ptr [esi + 01Ch]
push 041000000h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_693a51
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 018h]
push 03Bh
push 0
push ecx
jmp short loc_693a5d
loc_693a51:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 018h]
push 039h
push 0
push eax
loc_693a5d:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 014h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
loc_693a79:
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_693af4
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_693aa7
cmp word ptr [ecx + 02Ch], 038h
jne short loc_693ad0
test ecx, ecx
je short loc_693aa7
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_693aa7:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 018h]
push 041000000h
push 03Ah
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 014h], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_693ad0:
fld dword ptr [esi + 020h]
loc_693ad3:
fld dword ptr ds:[unk_870a90]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_693aea
fstp st(0)
fld dword ptr ds:[unk_870a90]
loc_693aea:
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 024h]
pop esi
ret 4
loc_693af4:
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_693b52
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_693b22
cmp word ptr [ecx + 02Ch], 03Ah
jne short loc_693b4b
test ecx, ecx
je short loc_693b22
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_693b22:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 018h]
push 041000000h
push 038h
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 014h], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_693b4b:
fld dword ptr [esi + 020h]
fchs
jmp short loc_693ad3
loc_693b52:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_693b77
mov cx, word ptr [eax + 02Ch]
cmp cx, 038h
je short loc_693b69
cmp cx, 03Ah
jne short loc_693b77
loc_693b69:
and byte ptr [eax + 02Eh], 0FEh
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 01Ch], 0C0800000h
loc_693b77:
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
