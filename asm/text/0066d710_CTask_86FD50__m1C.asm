.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlayerPed__GetMovingSpeed:near
extern CSurfaceData__IsSprint:near
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
extern _ZNK4CPed8IsPlayerEv:near
extern fOne:byte
extern fZero:byte
extern g_ikChainMan:byte
extern g_surfaceInfos:byte
extern sub_44e480:near
extern sub_4ce090:near
extern sub_6053d0:near
extern sub_60c520:near
extern sub_667a10:near
extern sub_667ad0:near
extern sub_667ca0:near
extern unk_858ca0:byte
extern unk_858f14:byte
extern unk_858f34:byte
public CTask_86FD50__m1C
public loc_66d766
public loc_66d771
public loc_66d79c
public loc_66d7c3
public loc_66d7d3
public loc_66d7dc
public loc_66d854
public loc_66d885
public loc_66d8c8
public loc_66d91c
public loc_66d99b
public loc_66d99f
public loc_66d9b1
public loc_66d9c8
public loc_66d9d8
public loc_66d9df
public loc_66d9f9
public loc_66d9fb
public loc_66da30
public loc_66da69
public loc_66da76
public loc_66da7c
public loc_66da90
public loc_66dae7
public loc_66db16
public loc_66db40
public loc_66db44
.text segment byte public use32 'CODE'
CTask_86FD50__m1C:
sub esp, 028h
push ebx
push esi
mov esi, dword ptr [esp + 034h]
mov ebx, dword ptr [esi + 0528h]
push edi
or ebx, 8
push esi
mov edi, ecx
mov dword ptr [esi + 0528h], ebx
call near ptr sub_667a10
test al, al
je short loc_66d771
mov al, byte ptr [edi + 020h]
test al, 010h
jne short loc_66d771
or al, 4
mov byte ptr [edi + 020h], al
test byte ptr [edi + 01Ch], 010h
je short loc_66d766
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66d766
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66d766:
pop edi
pop esi
mov al, 1
pop ebx
add esp, 028h
ret 4
loc_66d771:
mov eax, dword ptr [esi + 0474h]
test al, 8
push ebp
je short loc_66d79c
mov ecx, dword ptr [esi + 047Ch]
push 0
push esi
add ecx, 018Ch
call near ptr sub_6053d0
and dword ptr [esi + 0474h], 0FFFFFFF7h
jmp near ptr loc_66db16
loc_66d79c:
test al, al
jns short loc_66d7c3
mov ecx, dword ptr [esi + 047Ch]
push 1
push esi
add ecx, 018Ch
call near ptr sub_6053d0
and dword ptr [esi + 0474h], 0FFFFFF7Fh
jmp near ptr loc_66db16
loc_66d7c3:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_66d7d3
lea ebx, [eax + 030h]
mov dword ptr [esp + 03Ch], ebx
jmp short loc_66d7dc
loc_66d7d3:
lea eax, [esi + 4]
mov dword ptr [esp + 03Ch], eax
mov ebx, eax
loc_66d7dc:
fld dword ptr [edi + 0Ch]
lea ebp, [edi + 0Ch]
fsub dword ptr [ebx]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [ebp + 4]
mov dword ptr [esp + 024h], ecx
fsub dword ptr [ebx + 4]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fld dword ptr [ebx + 8]
mov dword ptr [esp + 028h], edx
fsub dword ptr [ebp + 8]
fabs
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
call near ptr sub_44e480
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_66d885
mov eax, dword ptr [edi + 8]
fld dword ptr ds:[unk_858f14]
cmp eax, 4
jne short loc_66d854
fstp st(0)
fld dword ptr ds:[unk_858f34]
loc_66d854:
mov ecx, dword ptr [esi + 047Ch]
fchs
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
push edx
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
jmp near ptr loc_66d9df
loc_66d885:
mov eax, dword ptr [edi + 8]
push eax
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_66d9d8
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
je short loc_66d8c8
push 0
mov ecx, esi
call near ptr sub_60c520
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
jmp near ptr loc_66d9df
loc_66d8c8:
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 018h]
shr edx, 9
add esp, 8
test dl, 1
jne near ptr loc_66d99f
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
je short loc_66d91c
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
mov ecx, dword ptr [eax + 038h]
test ecx, ecx
jne near ptr loc_66d99f
loc_66d91c:
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov edx, dword ptr [esi + 0480h]
lea eax, [eax + eax*4]
lea ebx, [ecx + eax*4]
mov al, byte ptr [edx + 084h]
test al, al
jne short loc_66d99b
movzx eax, byte ptr [esi + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr CSurfaceData__IsSprint
test al, al
jne short loc_66d99b
push 1
mov ecx, ebx
call near ptr sub_4ce090
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esp + 010h], ecx
push 2
mov ecx, ebx
call near ptr sub_4ce090
mov edx, dword ptr [esp + 010h]
cmp edx, dword ptr [eax + 010h]
je short loc_66d99b
push 0
mov ecx, esi
call near ptr CPlayerPed__GetMovingSpeed
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_66d99b
push 7
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov ebx, dword ptr [esp + 03Ch]
jmp short loc_66d9b1
loc_66d99b:
mov ebx, dword ptr [esp + 03Ch]
loc_66d99f:
cmp dword ptr [esi + 0534h], 7
jne short loc_66d9b1
push 6
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
loc_66d9b1:
test byte ptr [edi + 020h], 1
mov ecx, esi
je short loc_66d9c8
push ebp
call near ptr sub_60c520
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
jmp short loc_66d9df
loc_66d9c8:
push 0
call near ptr sub_60c520
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
jmp short loc_66d9df
loc_66d9d8:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 05Ch]
loc_66d9df:
fld dword ptr [edi + 018h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 01Ch]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_66d9f9
mov cl, 1
jmp short loc_66d9fb
loc_66d9f9:
xor cl, cl
loc_66d9fb:
fld dword ptr [ebp]
mov byte ptr [esp + 03Ch], 1
fsub dword ptr [edi + 024h]
fld dword ptr [ebp + 4]
fsub dword ptr [edi + 028h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr [esp + 02Ch]
faddp st(2), st(0)
fxch st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_66da30
mov byte ptr [esp + 03Ch], 0
loc_66da30:
test cl, cl
mov edx, ebx
mov eax, dword ptr [edx]
mov dword ptr [edi + 024h], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [edi + 028h], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 02Ch], edx
je short loc_66da90
mov cl, byte ptr [edi + 020h]
test cl, 010h
jne short loc_66da90
test byte ptr [esi + 0478h], 040h
jne short loc_66da69
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_66da90
loc_66da69:
test cl, 8
je short loc_66da76
mov al, byte ptr [esp + 03Ch]
test al, al
je short loc_66da90
loc_66da76:
or cl, 4
mov byte ptr [edi + 020h], cl
loc_66da7c:
push esi
mov ecx, edi
call near ptr sub_667ca0
pop ebp
pop edi
pop esi
mov al, 1
pop ebx
add esp, 028h
ret 4
loc_66da90:
mov cl, byte ptr [edi + 020h]
test cl, 8
jne short loc_66dae7
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 048h]
fxch st(1)
fadd dword ptr [ebx]
fstp dword ptr [esp + 010h]
fadd dword ptr [ebx + 4]
fld dword ptr [ebp]
fsub dword ptr [esp + 010h]
fld dword ptr [ebp + 4]
fsub st(0), st(2)
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr [esp + 02Ch]
faddp st(2), st(0)
fxch st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jp short loc_66dae7
test cl, 010h
je short loc_66da76
loc_66dae7:
test cl, 2
jne short loc_66da7c
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push 0
push 0
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esi + 055Ch]
add esp, 014h
loc_66db16:
mov al, byte ptr [edi + 01Ch]
test al, 020h
je short loc_66db44
test al, 010h
je short loc_66db40
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66db40
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66db40:
and byte ptr [edi + 01Ch], 0DFh
loc_66db44:
push esi
mov ecx, edi
call near ptr sub_667ad0
mov al, byte ptr [edi + 020h]
and al, 0EFh
pop ebp
mov byte ptr [edi + 020h], al
pop edi
pop esi
xor al, al
pop ebx
add esp, 028h
ret 4
.text ends
end
