.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed:near
extern _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D:near
extern _ZN16CPedIntelligence22ClearTaskDuckSecondaryEv:near
extern _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:near
extern _ZN4CPad12DuckJustDownEv:near
extern _ZN4CPad12JumpJustDownEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19ExitVehicleJustDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPad9GetSprintEv:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_859ef8:byte
extern unk_8d2ff0:byte
extern unk_b6f178:byte
public _ZN23CTaskSimplePlayerOnFoot19PlayerControlDuckedEP10CPlayerPed
public loc_687fc9
public loc_687fe2
public loc_688100
public loc_688104
public loc_688160
public loc_68816c
public loc_68816f
public loc_688192
public loc_68819c
public loc_6881c3
public loc_688251
public loc_68828a
public loc_68832c
public loc_68837b
public loc_6883b2
public loc_6883be
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFoot19PlayerControlDuckedEP10CPlayerPed:
sub esp, 018h
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 047Ch]
push edi
push 1
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ebp, eax
test ebp, ebp
je near ptr loc_6883be
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx eax, ax
mov dword ptr [esp + 028h], eax
mov ecx, edi
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 028h], ecx
mov eax, dword ptr [esi + 0FCh]
test eax, eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 028h]
je short loc_687fc9
mov dword ptr [esp + 028h], 0
jmp short loc_687fe2
loc_687fc9:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_687fe2
mov dword ptr [esp + 028h], 03F800000h
loc_687fe2:
mov al, byte ptr [ebp + 018h]
test al, al
jne near ptr loc_6883be
mov al, byte ptr [ebp + 019h]
test al, al
jne near ptr loc_6883be
mov ecx, edi
call near ptr _ZN4CPad12DuckJustDownEv
test al, al
jne near ptr loc_68828a
mov ecx, edi
call near ptr _ZN4CPad9GetSprintEv
test al, al
jne near ptr loc_68828a
mov ecx, edi
call near ptr _ZN4CPad12JumpJustDownEv
test al, al
jne near ptr loc_68828a
mov ecx, edi
call near ptr _ZN4CPad19ExitVehicleJustDownEv
test al, al
jne near ptr loc_68828a
push esi
call near ptr _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed
add esp, 4
test al, al
je near ptr loc_68828a
mov ecx, edi
call near ptr _ZN4CPad9GetTargetEv
test al, al
je near ptr loc_6881c3
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + esi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne near ptr loc_6881c3
push esi
call near ptr _ZN10CGameLogic26IsPlayerUse2PlayerControlsEP10CPlayerPed
add esp, 4
test al, al
je near ptr loc_68819c
mov eax, dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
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
fst dword ptr [esp + 020h]
fsin
add esp, 014h
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 030h], 0
push esi
fchs
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
mov dword ptr [edx], eax
fcos
mov eax, dword ptr [esp + 034h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_688100
fld dword ptr ds:[fZero]
jmp short loc_688104
loc_688100:
fld dword ptr [esp + 028h]
loc_688104:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 4]
mov ecx, dword ptr [esi + 071Ch]
test ecx, ecx
fld dword ptr [esp + 018h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 014h]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fmul st(0), st(1)
fchs
fstp dword ptr [esp + 014h]
fstp st(0)
je short loc_688192
test eax, eax
lea edx, [eax + 030h]
jne short loc_688160
lea edx, [esi + 4]
loc_688160:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_68816c
add eax, 030h
jmp short loc_68816f
loc_68816c:
lea eax, [ecx + 4]
loc_68816f:
push edx
push eax
lea ecx, [esp + 020h]
push ecx
call near ptr CVector__Sub
fld dword ptr [esp + 024h]
fchs
add esp, 0Ch
fld dword ptr [esp + 01Ch]
fpatan
fstp dword ptr [esi + 055Ch]
jmp short loc_68819c
loc_688192:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 055Ch], edx
loc_68819c:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, ebp
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
mov edx, dword ptr [esi + 0480h]
mov dword ptr [edx + 014h], 0
pop edi
pop esi
pop ebp
add esp, 018h
ret 4
loc_6881c3:
fld dword ptr [esp + 028h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_688251
mov eax, dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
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
fst dword ptr [esi + 055Ch]
fld st(0)
add esp, 014h
fsin
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 030h], 0
push esi
fchs
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx], eax
fcos
mov eax, dword ptr [esp + 034h]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
jne short loc_688251
mov dword ptr [esp + 028h], 0
loc_688251:
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esi + 0480h]
mov edx, dword ptr [esp + 028h]
fchs
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 014h], edx
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, ebp
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
pop edi
pop esi
pop ebp
add esp, 018h
ret 4
loc_68828a:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence22ClearTaskDuckSecondaryEv
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je near ptr loc_68832c
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov edx, dword ptr [eax + 030h]
mov eax, dword ptr [edx + 018h]
shr eax, 1
test al, 1
jne short loc_68832c
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_6883be
mov ecx, dword ptr ds:[unk_8d2ff0]
mov edx, dword ptr [esi + 018h]
push ecx
push 032h
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
or byte ptr [eax + 02Eh], 1
mov eax, dword ptr [esi + 0480h]
mov dword ptr [eax + 014h], 03F800000h
mov ecx, dword ptr [esi + 047Ch]
add esp, 010h
lea edx, [esp + 010h]
push edx
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
pop edi
pop esi
pop ebp
add esp, 018h
ret 4
loc_68832c:
mov ecx, edi
call near ptr _ZN4CPad9GetSprintEv
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_858b8c]
test al, al
fnstsw ax
je short loc_68837b
test ah, 041h
jne short loc_6883be
mov eax, dword ptr ds:[unk_8d2ff0]
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push eax
push 1
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 1
mov eax, dword ptr [esi + 0480h]
mov dword ptr [eax + 014h], 03FC00000h
mov eax, 6
jmp short loc_6883b2
loc_68837b:
test ah, 041h
jne short loc_6883be
mov ecx, dword ptr ds:[unk_8d2ff0]
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push ecx
push 0
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 1
mov ecx, dword ptr [esi + 0480h]
mov dword ptr [ecx + 014h], 03FC00000h
mov eax, 4
loc_6883b2:
mov dword ptr [esi + 0534h], eax
mov dword ptr [esi + 0538h], eax
loc_6883be:
pop edi
pop esi
pop ebp
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
