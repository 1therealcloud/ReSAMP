.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed:near
extern _ZN16CPedIntelligence20SetTaskDuckSecondaryEt:near
extern _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:near
extern _ZN4CPad12DuckJustDownEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN7CCamera24Using1stPersonWeaponModeEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern fOne:byte
extern fZero:byte
extern sub_540dc0:near
extern sub_540e20:near
extern unk_858b88:byte
extern unk_b6f178:byte
public _ZN23CTaskSimplePlayerOnFoot24PlayerControlZeldaWeaponEP10CPlayerPed
public loc_687cbf
public loc_687ced
public loc_687cf5
public loc_687dd2
public loc_687dd6
public loc_687e20
public loc_687e61
public loc_687e65
public loc_687e73
public loc_687e8a
public loc_687e96
public loc_687e99
public loc_687eb1
public loc_687eec
public loc_687eee
public loc_687f1f
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFoot24PlayerControlZeldaWeaponEP10CPlayerPed:
sub esp, 01Ch
push ebx
push esi
mov esi, dword ptr [esp + 028h]
mov ecx, dword ptr [esi + 047Ch]
push edi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ebx, eax
test ebx, ebx
je near ptr loc_687f1f
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne near ptr loc_687f1f
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov edi, eax
mov eax, dword ptr [ebx + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 2
test cl, 1
je short loc_687cbf
push esi
call near ptr _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed
add esp, 4
test al, al
jne short loc_687cbf
mov ecx, offset TheCamera
call near ptr _ZN7CCamera24Using1stPersonWeaponModeEv
test al, al
je short loc_687ced
push esi
mov ecx, edi
call near ptr sub_540e20
movsx edx, ax
mov dword ptr [esp + 02Ch], edx
push esi
mov ecx, edi
fild dword ptr [esp + 030h]
fstp dword ptr [esp + 010h]
call near ptr sub_540dc0
movsx eax, ax
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fld dword ptr [esp + 0Ch]
jmp short loc_687cf5
loc_687cbf:
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx ecx, ax
mov dword ptr [esp + 02Ch], ecx
mov ecx, edi
fild dword ptr [esp + 02Ch]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx edx, ax
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fld dword ptr [esp + 0Ch]
jmp short loc_687cf5
loc_687ced:
fld dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
loc_687cf5:
fxch st(1)
push esi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed
add esp, 4
test al, al
je near ptr loc_687eb1
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_687e73
mov eax, dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
push eax
fchs
push ecx
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fld st(0)
fsin
mov eax, dword ptr [esi + 071Ch]
add esp, 014h
push 0
sub esp, 0Ch
test eax, eax
mov dword ptr [esp + 034h], 0
fchs
fst dword ptr [esp + 01Ch]
fstp dword ptr [esp + 02Ch]
fld st(0)
fcos
fst dword ptr [esp + 020h]
fstp dword ptr [esp + 030h]
je short loc_687e20
mov eax, dword ptr [esp + 02Ch]
fstp st(0)
mov ecx, dword ptr [esp + 030h]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
push esi
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_687dd2
fld dword ptr ds:[fZero]
jmp short loc_687dd6
loc_687dd2:
fld dword ptr [esp + 02Ch]
loc_687dd6:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 018h]
fstp st(0)
jmp short loc_687e73
loc_687e20:
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esi + 055Ch]
mov edx, dword ptr [esp + 020h]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
push esi
mov dword ptr [esp + 034h], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_687e61
fld dword ptr ds:[fZero]
jmp short loc_687e65
loc_687e61:
fld dword ptr [esp + 02Ch]
loc_687e65:
fchs
mov dword ptr [esp + 014h], 0
fstp dword ptr [esp + 018h]
loc_687e73:
mov ecx, dword ptr [esi + 071Ch]
test ecx, ecx
je short loc_687eb1
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_687e8a
lea edx, [esi + 4]
loc_687e8a:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_687e96
add eax, 030h
jmp short loc_687e99
loc_687e96:
lea eax, [ecx + 4]
loc_687e99:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fxch st(1)
fchs
fxch st(1)
fpatan
fstp dword ptr [esi + 055Ch]
loc_687eb1:
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_687eec
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_687eee
loc_687eec:
fstp st(0)
loc_687eee:
lea edx, [esp + 014h]
push edx
mov ecx, ebx
call near ptr _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
mov ecx, edi
call near ptr _ZN4CPad12DuckJustDownEv
test al, al
je short loc_687f1f
push esi
call near ptr _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed
add esp, 4
test al, al
je short loc_687f1f
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
loc_687f1f:
pop edi
pop esi
pop ebx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
