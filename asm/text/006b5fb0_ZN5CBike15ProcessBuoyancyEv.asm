.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern _CEvent_85B2E0__destructor:near
extern _ZN10CPlayerPed18HandlePlayerBreathEbf:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_:near
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern __CIpow:near
extern _eh_handler_6b5fb0:near
extern fOne:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern mod_Buoyancy:byte
extern sub_4afcf0:near
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c98:byte
extern unk_858ce8:byte
extern unk_858ee8:byte
extern unk_858ef4:byte
extern unk_87124c:byte
extern unk_871284:byte
public _ZN5CBike15ProcessBuoyancyEv
public loc_6b6076
public loc_6b607c
public loc_6b60bf
public loc_6b60c1
public loc_6b60d5
public loc_6b6100
public loc_6b6104
public loc_6b61b1
public loc_6b61d0
public loc_6b6201
public loc_6b6230
public loc_6b6251
public loc_6b631d
public loc_6b639d
public loc_6b63a5
public loc_6b63e6
public loc_6b63ed
public loc_6b6401
public loc_6b642b
public loc_6b6443
public loc_6b650c
public loc_6b6587
public loc_6b658f
public loc_6b65cb
public loc_6b65e0
public loc_6b65fa
.text segment byte public use32 'CODE'
_ZN5CBike15ProcessBuoyancyEv:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6b5fb0
push eax
mov dword ptr fs:[0], esp
sub esp, 0B4h
push ebx
push ebp
push esi
push edi
mov esi, ecx
mov edx, dword ptr [esi + 0A0h]
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 028h]
push ecx
push edx
push esi
mov ecx, offset mod_Buoyancy
call near ptr _ZN9cBuoyancy15ProcessBuoyancyEP9CPhysicalfP7CVectorS3_
test al, al
je near ptr loc_6b65e0
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esi + 040h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov edi, 08000000h
mov dword ptr [eax + 8], ecx
or ebx, edi
mov ecx, esi
mov dword ptr [esi + 040h], ebx
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
fld dword ptr ds:[unk_858c58]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6b6076
fld dword ptr ds:[unk_858c58]
jmp short loc_6b607c
loc_6b6076:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
loc_6b607c:
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[gravity]
fdivr dword ptr [esp + 020h]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[gravity]
fcom dword ptr [esi + 0A0h]
fnstsw ax
test ah, 041h
jne short loc_6b60bf
fdiv dword ptr [esi + 0A0h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_87124c]
fstp dword ptr [esp + 010h]
jmp short loc_6b60c1
loc_6b60bf:
fstp st(0)
loc_6b60c1:
test byte ptr [esi + 040h], 1
je short loc_6b60d5
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 010h]
loc_6b60d5:
fld dword ptr [esp + 010h]
fmul dword ptr ds:[g_blendDistInv_]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[unk_858b8c]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6b6100
fstp st(0)
mov dword ptr [esp + 014h], 03F000000h
jmp short loc_6b6104
loc_6b6100:
fstp dword ptr [esp + 014h]
loc_6b6104:
fld dword ptr [esp + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 044h]
lea ebx, [esi + 044h]
fstp dword ptr [ebx]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [ebx + 4]
fld st(0)
fmul dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
fld st(0)
fmul dword ptr [esi + 050h]
fstp dword ptr [esi + 050h]
fld st(0)
fmul dword ptr [esi + 054h]
fstp dword ptr [esi + 054h]
fmul dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 041h
je short loc_6b61d0
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_6b61b1
fld dword ptr [esi + 0710h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 044h
jnp short loc_6b61d0
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 044h
jnp short loc_6b61d0
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 044h
jnp short loc_6b61d0
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 044h
jnp short loc_6b61d0
loc_6b61b1:
mov ecx, dword ptr [esi + 040h]
mov al, byte ptr [esi + 042Bh]
and ecx, 0FFFFFEFFh
and al, 0BFh
mov dword ptr [esi + 040h], ecx
mov byte ptr [esi + 042Bh], al
jmp near ptr loc_6b65fa
loc_6b61d0:
mov al, byte ptr [esi + 042Bh]
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[unk_858ef4]
mov ecx, dword ptr [esi + 040h]
or al, 040h
mov byte ptr [esi + 042Bh], al
or ecx, 0100h
fnstsw ax
mov dword ptr [esi + 040h], ecx
test ah, 5
jp short loc_6b6201
mov dword ptr [esi + 04Ch], 0BDCCCCCDh
loc_6b6201:
mov eax, dword ptr [esi + 0460h]
xor ebp, ebp
cmp eax, ebp
je near ptr loc_6b63e6
or dword ptr [eax + 040h], edi
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6b6230
test byte ptr [esi + 0614h], 4
jne near ptr loc_6b63ed
loc_6b6230:
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b6251
mov ecx, dword ptr [esi + 0460h]
push 03F800000h
push 1
call near ptr _ZN10CPlayerPed18HandlePlayerBreathEbf
loc_6b6251:
fld dword ptr [esi + 0710h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b631d
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b631d
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b631d
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6b631d
mov eax, dword ptr [esi + 0D8h]
push ebp
push 1
push ebp
push ebp
push ebp
push 035h
push ebp
mov ecx, eax
push ecx
lea edx, [esi + 0E0h]
push edx
push ebx
push esi
lea ecx, [esp + 070h]
mov dword ptr [esp + 040h], eax
call near ptr sub_4afcf0
mov eax, dword ptr [esi + 0460h]
mov eax, dword ptr [eax + 047Ch]
push ebp
lea ecx, [esp + 048h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0D4h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
mov al, byte ptr [esi + 0428h]
and al, 0EFh
lea ecx, [esp + 044h]
mov byte ptr [esi + 0428h], al
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
jmp near ptr loc_6b63ed
loc_6b631d:
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_6b63ed
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ebp
push 3
push 035h
push edx
push esi
lea ecx, [esp + 044h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 1
push ebp
push ebp
push 3
push 035h
push eax
push esi
lea ecx, [esp + 060h]
mov dword ptr [esp + 0E8h], ebp
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov ecx, dword ptr [esi + 0460h]
push ecx
lea ecx, [esp + 048h]
mov byte ptr [esp + 0D0h], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_6b639d
mov eax, dword ptr [esi + 0460h]
push 1
lea edx, [esp + 080h]
push edx
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_6b63a5
loc_6b639d:
mov byte ptr [esp + 086h], 1
loc_6b63a5:
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push ebp
lea edx, [esp + 048h]
push edx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 044h]
mov byte ptr [esp + 0CCh], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 030h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
jmp short loc_6b63ed
loc_6b63e6:
and byte ptr [esi + 0428h], 0EFh
loc_6b63ed:
mov al, byte ptr [esi + 0488h]
test al, al
jbe near ptr loc_6b65fa
lea edi, [esi + 0464h]
loc_6b6401:
mov eax, dword ptr [edi]
test eax, eax
je near ptr loc_6b65cb
or dword ptr [eax + 040h], 08000000h
mov ecx, dword ptr [edi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b642b
mov ecx, dword ptr [edi]
push 03F800000h
push 1
call near ptr _ZN10CPlayerPed18HandlePlayerBreathEbf
loc_6b642b:
mov ecx, dword ptr [edi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6b6443
test byte ptr [esi + 0614h], 4
jne near ptr loc_6b65cb
loc_6b6443:
fld dword ptr [esi + 0710h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b650c
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b650c
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp near ptr loc_6b650c
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6b650c
mov eax, dword ptr [esi + 0D8h]
push 0
push 0
push 0
push 0
push 0
push 035h
push 0
mov ecx, eax
push ecx
lea edx, [esi + 0E0h]
push edx
push ebx
push esi
lea ecx, [esp + 0B4h]
mov dword ptr [esp + 040h], eax
call near ptr sub_4afcf0
mov eax, dword ptr [edi]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 08Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0D4h], 5
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 088h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
jmp near ptr loc_6b65cb
loc_6b650c:
mov ecx, dword ptr [edi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_6b65cb
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push 0
push 3
push 035h
push edx
push esi
lea ecx, [esp + 044h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 1
push 0
push 0
push 3
push 035h
push eax
push esi
lea ecx, [esp + 060h]
mov dword ptr [esp + 0E8h], 3
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov ecx, dword ptr [edi]
push ecx
lea ecx, [esp + 048h]
mov byte ptr [esp + 0D0h], 4
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_6b6587
mov eax, dword ptr [edi]
push 1
lea edx, [esp + 080h]
push edx
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_6b658f
loc_6b6587:
mov byte ptr [esp + 086h], 1
loc_6b658f:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 048h]
push edx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 044h]
mov byte ptr [esp + 0CCh], 3
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 030h]
mov dword ptr [esp + 0CCh], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
loc_6b65cb:
movzx eax, byte ptr [esi + 0488h]
inc ebp
add edi, 4
cmp ebp, eax
jl near ptr loc_6b6401
jmp short loc_6b65fa
loc_6b65e0:
mov cl, byte ptr [esi + 042Bh]
mov eax, dword ptr [esi + 040h]
and cl, 0BFh
and eax, 0F7FFFEFFh
mov byte ptr [esi + 042Bh], cl
mov dword ptr [esi + 040h], eax
loc_6b65fa:
mov ecx, dword ptr [esp + 0C4h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0C0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
