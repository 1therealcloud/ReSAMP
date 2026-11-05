.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:near
extern __ftol2:near
extern fZero:byte
extern unk_858b3c:byte
extern unk_96916e:byte
public _ZN10CPlayerPed18HandlePlayerBreathEbf
public loc_60a92a
public loc_60a92f
public loc_60a94d
public loc_60a981
.text segment byte public use32 'CODE'
_ZN10CPlayerPed18HandlePlayerBreathEbf:
mov al, byte ptr [esp + 4]
test al, al
push esi
mov esi, ecx
je short loc_60a94d
mov al, byte ptr ds:[unk_96916e]
test al, al
jne short loc_60a94d
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esi + 0480h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [ecx + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a92f
test dword ptr [esi + 0470h], 0100000h
je short loc_60a92f
fsubr dword ptr [ecx + 044h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60a92a
fstp st(0)
fld dword ptr ds:[fZero]
loc_60a92a:
fstp dword ptr [ecx + 044h]
jmp short loc_60a981
loc_60a92f:
fmul dword ptr ds:[unk_858b3c]
push 0
push 3
call near ptr __ftol2
push eax
push 035h
push esi
push esi
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
add esp, 018h
jmp short loc_60a981
loc_60a94d:
push edi
mov edi, dword ptr [esi + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [edi + 044h]
add esp, 4
pop edi
fnstsw ax
test ah, 041h
jne short loc_60a981
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 0480h]
fmul dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [eax + 044h]
fstp dword ptr [eax + 044h]
loc_60a981:
mov esi, dword ptr [esi + 0480h]
and dword ptr [esi + 034h], 0FFFFFF7Fh
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
