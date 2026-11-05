.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern __ftol2:near
extern _eh_handler_6296d0:near
extern dummy_622790:near
extern fDamage:byte
extern unk_858b38:byte
extern unk_858c4c:byte
public sub_6296d0
public loc_629737
public loc_629761
public loc_629854
public loc_629874
public loc_629898
public loc_6298c4
.text segment byte public use32 'CODE'
sub_6296d0:
mov eax, dword ptr fs:[0]
mov edx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
push -1
push offset _eh_handler_6296d0
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
lea ecx, [eax + eax*4]
mov ecx, dword ptr [edx + ecx*4]
test ecx, ecx
je near ptr loc_629898
mov dl, byte ptr [ecx + 010h]
test dl, dl
je near ptr loc_629898
mov cl, byte ptr [esi + 8]
test cl, cl
je short loc_629737
push 041000000h
push 015Ch
push eax
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esi + 018h], eax
jmp near ptr loc_629874
loc_629737:
mov cl, byte ptr [esi + 015h]
test cl, cl
jne short loc_629761
mov edx, dword ptr [esp + 06Ch]
push 041000000h
push 015Dh
push eax
mov eax, dword ptr [edx + 018h]
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esi + 018h], eax
jmp near ptr loc_629874
loc_629761:
push edi
mov edi, dword ptr [esp + 070h]
mov ecx, dword ptr [edi + 018h]
push 041000000h
push 015Eh
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esi + 0Ch]
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov ecx, dword ptr [edx + eax*1 + 05A0h]
add esp, 010h
push 0
push 3
push ecx
mov ecx, dword ptr ds:[fDamage]
push ecx
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr [esi + 0Ch]
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov ecx, dword ptr [edx + eax*1 + 05A0h]
mov edx, dword ptr [edi + 046Ch]
shr edx, 8
and edx, 0FFFFFF01h
push edx
push 0
push 0
push 3
push ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ecx
push eax
lea ecx, [esp + 038h]
mov dword ptr [esp + 084h], 0
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push edi
lea ecx, [esp + 020h]
mov byte ptr [esp + 06Ch], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_629854
push 1
lea edx, [esp + 058h]
push edx
push edi
lea ecx, [esp + 014h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
mov dl, byte ptr [esp + 041h]
mov edi, dword ptr [edi + 047Ch]
mov eax, dword ptr [esi + 010h]
push 0
lea ecx, [esp + 020h]
or dl, 4
push ecx
lea ecx, [edi + 068h]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 050h], 015Eh
mov dword ptr [esp + 054h], 041000000h
mov dword ptr [esp + 058h], 03F800000h
mov byte ptr [esp + 049h], dl
call near ptr _ZN11CEventGroup3AddER6CEventb
loc_629854:
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 068h], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 8]
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
pop edi
loc_629874:
mov ecx, dword ptr [esi + 018h]
push esi
push offset dummy_622790
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov byte ptr [esi + 015h], 1
pop esi
mov ecx, dword ptr [esp + 058h]
mov dword ptr fs:[0], ecx
add esp, 064h
ret 4
loc_629898:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [esi + 01Ch]
add ecx, eax
mov eax, ecx
cmp eax, 02710h
mov dword ptr [esi + 01Ch], ecx
jbe short loc_6298c4
mov byte ptr [esi + 014h], 1
loc_6298c4:
mov ecx, dword ptr [esp + 05Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 064h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
