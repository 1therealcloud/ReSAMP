.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Pi:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN18CTaskSimpleJetPack11DropJetPackEP4CPed:near
extern _ZN23CTaskSimplePlayerOnFoot19ProcessPlayerWeaponEP10CPlayerPed:near
extern _ZN4CPad11GetLookLeftEv:near
extern _ZN4CPad12GetLookRightEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad14GetExitVehicleEv:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetLookBehindForCarEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera16GetLookDirectionEv:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern __CIpow:near
extern _max:near
extern _max_0:near
extern _minusPi:byte
extern _twoPi:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern gravity:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858b88:byte
extern unk_858ca8:byte
extern unk_858cc4:byte
extern unk_859044:byte
extern unk_870638:byte
extern unk_8d2f3c:byte
extern unk_8d2f48:byte
extern unk_8d2f50:byte
extern unk_8d2f54:byte
extern unk_b6f081:byte
extern unk_b6f178:byte
extern unk_b6f32c:byte
public _ZN18CTaskSimpleJetPack19ProcessControlInputEP10CPlayerPed
public loc_67e821
public loc_67e84f
public loc_67e926
public loc_67e92a
public loc_67e99c
public loc_67e9a4
public loc_67e9db
public loc_67e9e3
public loc_67ea18
public loc_67ea51
public loc_67ead6
public loc_67eaf1
public loc_67eaf3
public loc_67eb22
public loc_67eb7d
public loc_67eb8a
public loc_67ebb0
public loc_67ebb3
public loc_67ebbf
public loc_67ebc2
public loc_67ec24
public loc_67ec28
public loc_67ed1a
public loc_67ed1c
public loc_67ed43
public loc_67ed66
public loc_67ed69
public loc_67eda4
public loc_67edc2
public loc_67edd8
public loc_67ede8
public loc_67ee2a
public loc_67ee70
public loc_67ee9e
public loc_67eea6
public loc_67eea9
public loc_67eeec
public loc_67eeff
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack19ProcessControlInputEP10CPlayerPed:
sub esp, 024h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 038h]
mov esi, ecx
mov ecx, edi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebp, eax
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
mov ebx, 1
add esp, 8
cmp ecx, ebx
jne short loc_67e821
mov ecx, dword ptr [eax + 018h]
shr ecx, 1
db 084h,0CBh ; test bl, cl
je short loc_67e821
mov edx, dword ptr [edi + 047Ch]
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_67e821
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
test eax, eax
jne short loc_67e821
mov ecx, dword ptr [edi + 047Ch]
mov ecx, dword ptr [ecx + 014h]
push edi
call near ptr _ZN23CTaskSimplePlayerOnFoot19ProcessPlayerWeaponEP10CPlayerPed
loc_67e821:
test byte ptr [edi + 046Ch], bl
je short loc_67e84f
cmp dword ptr [edi + 0534h], 4
jge short loc_67e84f
mov ecx, ebp
call near ptr _ZN4CPad14GetExitVehicleEv
test al, al
je short loc_67e84f
push edi
mov ecx, esi
call near ptr _ZN18CTaskSimpleJetPack11DropJetPackEP4CPed
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 4
loc_67e84f:
mov ecx, ebp
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx edx, ax
mov dword ptr [esp + 038h], edx
mov ecx, ebp
fild dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx eax, ax
mov dword ptr [esp + 014h], eax
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
fild dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_859044]
fstp dword ptr [esp + 010h]
je near ptr loc_67ea51
test byte ptr [edi + 046Ch], bl
jne near ptr loc_67ea51
movzx edx, byte ptr ds:[unk_b6f081]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b88]
imul edx, edx, 0238h
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b88]
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
add edx, offset unk_b6f32c
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 02Ch], ecx
mov ecx, offset TheCamera
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 030h], edx
call near ptr _ZN7CCamera16GetLookDirectionEv
cmp eax, 3
fld dword ptr [esp + 028h]
je short loc_67e926
fmul dword ptr ds:[fMinusOne]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[fMinusOne]
jmp short loc_67e92a
loc_67e926:
fld dword ptr [esp + 02Ch]
loc_67e92a:
fxch st(1)
fchs
fxch st(1)
fpatan
fstp dword ptr [edi + 055Ch]
fld dword ptr ds:[unk_8d2f54]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2f48]
fxch st(1)
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fstp dword ptr [esi + 014h]
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67e9a4
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b1c]
fsubr dword ptr [esi + 010h]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_67e99c
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_67e99c:
fstp dword ptr [esi + 010h]
jmp near ptr loc_67eb8a
loc_67e9a4:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67e9e3
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr [esi + 010h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_67e9db
fstp st(0)
fld dword ptr ds:[fOne]
loc_67e9db:
fstp dword ptr [esi + 010h]
jmp near ptr loc_67eb8a
loc_67e9e3:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67ea18
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr ds:[g_blendDistInv_]
fsubr dword ptr [esi + 010h]
fstp dword ptr [esp]
push 0
call near ptr _max_0
fstp dword ptr [esi + 010h]
add esp, 8
jmp near ptr loc_67eb8a
loc_67ea18:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_67eb8a
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr [esi + 010h]
fstp dword ptr [esp]
push 0
call near ptr _max
fstp dword ptr [esi + 010h]
add esp, 8
jmp near ptr loc_67eb8a
loc_67ea51:
mov eax, dword ptr [edi + 071Ch]
test eax, eax
jne near ptr loc_67eb22
test byte ptr [edi + 046Ch], bl
jne near ptr loc_67eb22
mov ecx, ebp
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne near ptr loc_67eb22
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b88]
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_67eaf1
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d2f50]
fadd dword ptr [edi + 055Ch]
fcom dword ptr ds:[_Pi]
fst dword ptr [edi + 055Ch]
fnstsw ax
test ah, 041h
jne short loc_67ead6
fsub dword ptr ds:[_twoPi]
fstp dword ptr [edi + 055Ch]
jmp short loc_67eaf3
loc_67ead6:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_67eaf1
fadd dword ptr ds:[_twoPi]
fstp dword ptr [edi + 055Ch]
jmp short loc_67eaf3
loc_67eaf1:
fstp st(0)
loc_67eaf3:
fld dword ptr ds:[unk_8d2f54]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2f48]
fxch st(1)
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fstp dword ptr [esi + 014h]
jmp short loc_67eb8a
loc_67eb22:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67eb7d
mov eax, dword ptr [esp + 038h]
fld dword ptr [esp + 020h]
push eax
fchs
push ecx
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fsub dword ptr ds:[unk_b6f178]
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [edi + 055Ch]
fld dword ptr ds:[unk_8d2f48]
add esp, 014h
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_870638]
fstp dword ptr [esi + 014h]
jmp short loc_67eb8a
loc_67eb7d:
mov edx, dword ptr [edi + 0480h]
mov dword ptr [edx + 014h], 0
loc_67eb8a:
mov eax, dword ptr [edi + 071Ch]
test eax, eax
je near ptr loc_67ed1c
test byte ptr [edi + 046Ch], bl
jne near ptr loc_67ed1c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_67ebb0
add ecx, 030h
jmp short loc_67ebb3
loc_67ebb0:
lea ecx, [eax + 4]
loc_67ebb3:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_67ebbf
add eax, 030h
jmp short loc_67ebc2
loc_67ebbf:
lea eax, [edi + 4]
loc_67ebc2:
fld dword ptr [eax]
fsub dword ptr [ecx]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fabs
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 038h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_67ed1a
fld dword ptr ds:[unk_858b1c]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne short loc_67ec24
fld dword ptr ds:[unk_858b1c]
jmp short loc_67ec28
loc_67ec24:
fld dword ptr [esp + 038h]
loc_67ec28:
fdivr dword ptr ds:[fOne]
sub esp, 0Ch
mov eax, esp
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fxch st(2)
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
fdiv dword ptr [esp + 020h]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b3c]
fst dword ptr [esp + 044h]
fmulp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 044h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[gravity]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_8d2f3c]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr ds:[unk_8d2f3c]
fstp dword ptr [esp + 038h]
fmul dword ptr ds:[unk_8d2f3c]
fld dword ptr [edi + 08Ch]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fxch st(1)
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fld dword ptr [esp + 024h]
mov dword ptr [eax], ecx
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
jmp short loc_67ed1c
loc_67ed1a:
fstp st(0)
loc_67ed1c:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je short loc_67eda4
test byte ptr [edi + 046Ch], bl
jne short loc_67eda4
mov ecx, ebp
mov byte ptr [esi + 0Dh], 0
call near ptr _ZN4CPad8GetBrakeEv
test ax, ax
je short loc_67ed43
mov byte ptr [esi + 0Eh], 0FFh
jmp short loc_67ed69
loc_67ed43:
mov ecx, ebp
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
jne short loc_67ed66
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_67ed66
mov byte ptr [esi + 0Eh], 0
jmp short loc_67ed69
loc_67ed66:
mov byte ptr [esi + 0Eh], bl
loc_67ed69:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_67ee70
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[g_blendDistInv_]
fsubr dword ptr [esi + 010h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne near ptr loc_67eea6
jmp near ptr loc_67ee9e
loc_67eda4:
mov ecx, ebp
call near ptr _ZN4CPad19GetLookBehindForCarEv
test al, al
je short loc_67edc2
mov byte ptr [esi + 0Dh], bl
mov byte ptr [esi + 0Eh], 0
mov dword ptr [esi + 010h], 0
jmp near ptr loc_67eea9
loc_67edc2:
mov ecx, ebp
mov byte ptr [esi + 0Dh], 0
call near ptr _ZN4CPad8GetBrakeEv
test ax, ax
je short loc_67edd8
mov byte ptr [esi + 0Eh], 0FFh
jmp short loc_67ede8
loc_67edd8:
mov ecx, ebp
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
setne dl
mov byte ptr [esi + 0Eh], dl
loc_67ede8:
mov ecx, ebp
call near ptr _ZN4CPad11GetLookLeftEv
test al, al
je short loc_67ee2a
mov ecx, ebp
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne short loc_67ee2a
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b1c]
fsubr dword ptr [esi + 010h]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne near ptr loc_67eea6
fstp st(0)
fld dword ptr ds:[fMinusOne]
jmp short loc_67eea6
loc_67ee2a:
mov ecx, ebp
call near ptr _ZN4CPad12GetLookRightEv
test al, al
je near ptr loc_67ed69
mov ecx, ebp
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne near ptr loc_67ed69
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b1c]
fadd dword ptr [esi + 010h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_67eea6
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_67eea6
loc_67ee70:
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67eea9
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr [esi + 010h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_67eea6
loc_67ee9e:
fstp st(0)
fld dword ptr ds:[fZero]
loc_67eea6:
fstp dword ptr [esi + 010h]
loc_67eea9:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67eeff
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edi, dword ptr [edi + 0480h]
fmul dword ptr ds:[unk_858ca8]
fld dword ptr [esp + 010h]
fsub dword ptr [edi + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_67eeec
fadd dword ptr [edi + 014h]
fstp dword ptr [edi + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 4
loc_67eeec:
mov eax, dword ptr [esp + 010h]
fstp st(0)
mov dword ptr [edi + 014h], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 4
loc_67eeff:
mov ecx, dword ptr [edi + 0480h]
pop edi
pop esi
pop ebp
mov dword ptr [ecx + 014h], 0
pop ebx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
