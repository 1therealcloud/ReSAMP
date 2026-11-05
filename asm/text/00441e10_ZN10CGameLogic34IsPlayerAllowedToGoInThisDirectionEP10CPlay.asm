.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic17MaxPlayerDistanceE:byte
extern _ZN10CGameLogic18n2PlayerPedInFocusE:byte
extern _ZN10CGameLogic20bLimitPlayerDistanceE:byte
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera18GetGameCamPositionEv:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern fZero:byte
extern unk_b7cf28:byte
public _ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf
public loc_441ebf
public loc_441ec7
public loc_441ed3
public loc_441ee3
public loc_441eea
public loc_441ef7
public loc_441f05
public loc_441f15
public loc_441f1f
public loc_441f28
public loc_441f2b
public loc_441f34
public loc_441f37
public loc_441f40
public loc_441f48
public loc_441f93
public loc_441f9c
public loc_441fa5
public loc_441fad
public loc_441ff2
public loc_441ffa
public loc_441fff
public loc_44200a
.text segment byte public use32 'CODE'
_ZN10CGameLogic34IsPlayerAllowedToGoInThisDirectionEP10CPlayerPed7CVectorf:
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
sub esp, 018h
test ecx, ecx
push ebx
push esi
je near ptr loc_44200a
mov esi, dword ptr ds:[unk_b7cf28]
test esi, esi
je near ptr loc_44200a
mov al, byte ptr ds:[_ZN10CGameLogic20bLimitPlayerDistanceE]
test al, al
je near ptr loc_44200a
mov eax, dword ptr ds:[_ZN10CGameLogic18n2PlayerPedInFocusE]
cmp eax, 2
jae near ptr loc_441ed3
mov esi, dword ptr [esp + 024h]
imul eax, eax, 0190h
cmp esi, dword ptr [eax + _ZN6CWorld7PlayersE]
je near ptr loc_44200a
push 0
push 5
lea eax, [esp + 01Ch]
push eax
mov ecx, esi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 03E4CCCCDh
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_441ebf
push 0
push 1
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 030h]
push ecx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18GetGameCamPositionEv
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_441ec7
loc_441ebf:
pop esi
xor al, al
pop ebx
add esp, 018h
ret
loc_441ec7:
mov esi, dword ptr ds:[unk_b7cf28]
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
loc_441ed3:
mov ebx, dword ptr [ecx + 014h]
test ebx, ebx
je short loc_441ee3
lea edx, [ebx + 030h]
mov dword ptr [esp + 0Ch], edx
jmp short loc_441eea
loc_441ee3:
lea eax, [ecx + 4]
mov dword ptr [esp + 0Ch], eax
loc_441eea:
mov edx, dword ptr [esi + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_441ef7
lea eax, [esi + 4]
loc_441ef7:
test ebx, ebx
mov dword ptr [esp + 010h], eax
lea eax, [ebx + 030h]
jne short loc_441f05
lea eax, [ecx + 4]
loc_441f05:
test edx, edx
push ebp
mov dword ptr [esp + 0Ch], eax
push edi
lea ebp, [edx + 030h]
jne short loc_441f15
lea ebp, [esi + 4]
loc_441f15:
test ebx, ebx
lea edi, [ebx + 030h]
jne short loc_441f1f
lea edi, [ecx + 4]
loc_441f1f:
test edx, edx
je short loc_441f28
lea esi, [edx + 030h]
jmp short loc_441f2b
loc_441f28:
add esi, 4
loc_441f2b:
test ebx, ebx
je short loc_441f34
lea ecx, [ebx + 030h]
jmp short loc_441f37
loc_441f34:
add ecx, 4
loc_441f37:
test edx, edx
je short loc_441f40
lea eax, [edx + 030h]
jmp short loc_441f48
loc_441f40:
mov eax, dword ptr ds:[unk_b7cf28]
add eax, 4
loc_441f48:
fld dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 014h]
fld dword ptr [edi + 4]
pop edi
fsub dword ptr [esi + 4]
fmulp st(1), st(0)
fld dword ptr [ecx]
mov ecx, dword ptr [esp + 014h]
fsub dword ptr [ebp]
pop ebp
fld dword ptr [eax]
fsub dword ptr [ecx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[_ZN10CGameLogic17MaxPlayerDistanceE]
fadd dword ptr [esp + 034h]
fcompp
fnstsw ax
test ah, 041h
je near ptr loc_44200a
test edx, edx
je short loc_441f93
lea ecx, [edx + 030h]
jmp short loc_441f9c
loc_441f93:
mov ecx, dword ptr ds:[unk_b7cf28]
add ecx, 4
loc_441f9c:
test ebx, ebx
je short loc_441fa5
lea eax, [ebx + 030h]
jmp short loc_441fad
loc_441fa5:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
add eax, 4
loc_441fad:
fld dword ptr [eax]
mov edx, dword ptr ds:[_ZN6CWorld7PlayersE]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
fsub dword ptr [ecx + 8]
cmp eax, edx
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fmul dword ptr [esp + 028h]
faddp st(3), st(0)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
jne short loc_441ffa
test ah, 5
jnp short loc_441fff
loc_441ff2:
pop esi
xor eax, eax
pop ebx
add esp, 018h
ret
loc_441ffa:
test ah, 041h
jne short loc_441ff2
loc_441fff:
pop esi
mov eax, 1
pop ebx
add esp, 018h
ret
loc_44200a:
pop esi
mov al, 1
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
