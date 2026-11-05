.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern CPlayerPed__GetMovingSpeed:near
extern CSurfaceData__IsSprint:near
extern CTaskSimplePlayerOnFoot__PlayIdleAnimations:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:near
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed:near
extern _ZN16CPedIntelligence20SetTaskDuckSecondaryEt:near
extern _ZN4CPad12DuckJustDownEv:near
extern _ZN4CPad12JumpJustDownEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPad9GetSprintEv:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
extern _eh_handler_6883d0:near
extern fOne:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_4ce090:near
extern unk_858ca8:byte
extern unk_859044:byte
extern unk_b6f081:byte
extern unk_b6f178:byte
extern unk_b6f1a8:byte
public _ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb
public loc_688466
public loc_688487
public loc_68849c
public loc_68853e
public loc_68855e
public loc_688569
public loc_688572
public loc_6885b6
public loc_6885db
public loc_688650
public loc_688652
public loc_688667
public loc_6886b9
public loc_6886c5
public loc_6887c1
public loc_6887c3
public loc_6887dd
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb:
push -1
push offset _eh_handler_6883d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
mov eax, dword ptr ds:[unk_b6f178]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 038h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi + 0480h]
mov dword ptr [esp + 018h], ecx
xor ebp, ebp
push edi
mov ecx, esi
mov dword ptr [eax + 0Ch], ebp
mov dword ptr [eax + 010h], ebp
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebx, eax
mov ecx, ebx
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 03Ch], ecx
mov ecx, ebx
fild dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx edx, ax
mov dword ptr [esp + 03Ch], edx
cmp dword ptr [esi + 0FCh], ebp
fild dword ptr [esp + 03Ch]
fst dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_859044]
fstp dword ptr [esp + 03Ch]
je short loc_688466
mov dword ptr [esp + 03Ch], ebp
loc_688466:
cmp word ptr [ebx + 02Ah], bp
je short loc_688487
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_688487
mov dword ptr [esp + 03Ch], 03F800000h
jmp short loc_68849c
loc_688487:
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_688569
loc_68849c:
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
push eax
fchs
push ecx
fstp dword ptr [esp]
push ebp
push ebp
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esi + 055Ch]
fld st(0)
add esp, 014h
fsin
push ebp
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 038h], 0
push esi
fstp dword ptr [esp + 02Ch]
fcos
fld dword ptr [esp + 02Ch]
fchs
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
add esp, 014h
test al, al
je short loc_688569
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esi + 0480h]
fmul dword ptr ds:[unk_858ca8]
fld dword ptr [esp + 03Ch]
fsub dword ptr [ecx + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_68853e
fadd dword ptr [ecx + 014h]
fstp dword ptr [ecx + 014h]
jmp short loc_688572
loc_68853e:
fld dword ptr [esp + 03Ch]
fsub dword ptr [ecx + 014h]
fld st(1)
fchs
fcompp
fnstsw ax
test ah, 041h
jne short loc_68855e
fld dword ptr [ecx + 014h]
fsub st(0), st(1)
fstp dword ptr [ecx + 014h]
fstp st(0)
jmp short loc_688572
loc_68855e:
mov edx, dword ptr [esp + 03Ch]
fstp st(0)
mov dword ptr [ecx + 014h], edx
jmp short loc_688572
loc_688569:
mov eax, dword ptr [esi + 0480h]
mov dword ptr [eax + 014h], ebp
loc_688572:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 018h]
shr ecx, 9
add esp, 8
test cl, 1
jne near ptr loc_688667
mov eax, dword ptr [esi + 0568h]
cmp eax, ebp
je short loc_6885b6
mov eax, dword ptr [eax + 040h]
test al, 4
je short loc_6885b6
test al, 8
je near ptr loc_688667
loc_6885b6:
mov ecx, dword ptr [esi + 047Ch]
push ebp
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
je short loc_6885db
mov ecx, dword ptr [esi + 047Ch]
push ebp
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
cmp dword ptr [eax + 038h], ebp
jne near ptr loc_688667
loc_6885db:
mov eax, dword ptr [esi + 04D4h]
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea edi, [eax + edx*4]
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 084h]
test cl, cl
jne short loc_688652
movzx ecx, byte ptr [esi + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr CSurfaceData__IsSprint
test al, al
jne short loc_688652
push 1
mov ecx, edi
call near ptr sub_4ce090
mov ebp, dword ptr [eax + 010h]
push 2
mov ecx, edi
call near ptr sub_4ce090
cmp ebp, dword ptr [eax + 010h]
je short loc_688650
push 0
mov ecx, esi
call near ptr CPlayerPed__GetMovingSpeed
fcomp dword ptr ds:[fOne]
xor ebp, ebp
fnstsw ax
test ah, 1
jne short loc_688667
mov dword ptr [esi + 0534h], 7
jmp short loc_688667
loc_688650:
xor ebp, ebp
loc_688652:
mov ecx, ebx
call near ptr _ZN4CPad9GetSprintEv
test al, al
je short loc_688667
mov dword ptr [esi + 0534h], 6
loc_688667:
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
mov eax, dword ptr [esi + 018h]
push 0Bh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov eax, dword ptr [esi + 018h]
push 0Ch
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 010h
mov ecx, ebx
call near ptr _ZN4CPad12DuckJustDownEv
test al, al
je short loc_6886b9
push esi
call near ptr _ZN15CTaskSimpleDuck10CanPedDuckEP4CPed
add esp, 4
test al, al
je short loc_6886b9
mov al, byte ptr [esp + 040h]
test al, al
jne near ptr loc_6887dd
mov ecx, dword ptr [esi + 047Ch]
push ebp
call near ptr _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
jmp short loc_6886c5
loc_6886b9:
mov al, byte ptr [esp + 040h]
test al, al
jne near ptr loc_6887dd
loc_6886c5:
mov eax, dword ptr [esi + 046Ch]
test ah, 2
jne near ptr loc_6887dd
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
shr eax, 9
add esp, 8
test al, 1
jne near ptr loc_6887dd
mov ecx, ebx
call near ptr _ZN4CPad12JumpJustDownEv
test al, al
je near ptr loc_6887dd
mov ecx, ebx
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne near ptr loc_6887dd
cmp dword ptr [esi + 0FCh], ebp
jne near ptr loc_6887dd
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
mov ax, word ptr [ecx + unk_b6f1a8]
db 066h,03Dh,07h,00h ; cmp ax, 7
je near ptr loc_6887dd
db 066h,03Dh,08h,00h ; cmp ax, 8
je near ptr loc_6887dd
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je near ptr loc_6887dd
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je short loc_6887dd
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je short loc_6887dd
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je short loc_6887dd
mov ecx, esi
call near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_6887dd
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0D3h
je short loc_6887dd
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
cmp eax, ebp
mov dword ptr [esp + 034h], ebp
je short loc_6887c1
push ebp
mov ecx, eax
call near ptr ??0CTaskComplexJump@@QAE@I@Z
jmp short loc_6887c3
loc_6887c1:
xor eax, eax
loc_6887c3:
mov ecx, dword ptr [esi + 047Ch]
push ebp
push 3
push eax
add ecx, 4
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_6887dd:
mov ecx, dword ptr [esp + 01Ch]
push esi
call near ptr CTaskSimplePlayerOnFoot__PlayIdleAnimations
mov eax, dword ptr [esi + 0528h]
mov ecx, dword ptr [esp + 02Ch]
pop edi
or eax, 8
mov dword ptr [esi + 0528h], eax
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 028h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
