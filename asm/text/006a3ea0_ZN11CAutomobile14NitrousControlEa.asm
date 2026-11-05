.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAutomobile__createNitroParticles:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN4CPad11GetLookLeftEv:near
extern _ZN4CPad12GetLookRightEv:near
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPad19GetLookBehindForCarEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CVehicle13RemoveUpgradeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_859ef8:byte
extern unk_871084:byte
extern unk_871088:byte
public _ZN11CAutomobile14NitrousControlEa
public loc_6a3ec9
public loc_6a3ee5
public loc_6a3eeb
public loc_6a3f04
public loc_6a3f1d
public loc_6a3f22
public loc_6a3f41
public loc_6a3fa1
public loc_6a3fc0
public loc_6a402d
public loc_6a4064
public loc_6a4075
public loc_6a4098
public loc_6a40c9
.text segment byte public use32 'CODE'
_ZN11CAutomobile14NitrousControlEa:
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
push edi
xor edi, edi
test al, 0F8h
jne short loc_6a3ec9
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6a3ec9
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
loc_6a3ec9:
mov al, byte ptr [esp + 0Ch]
test al, al
jle short loc_6a3f22
or dword ptr [esi + 038Ch], 080000h
mov dword ptr [esi + 08A4h], 03F800000h
loc_6a3ee5:
mov byte ptr [esi + 048Ah], al
loc_6a3eeb:
mov ecx, dword ptr [esi + 0978h]
test ecx, ecx
je short loc_6a3f04
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0978h], 0
loc_6a3f04:
mov ecx, dword ptr [esi + 097Ch]
test ecx, ecx
je short loc_6a3f1d
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 097Ch], 0
loc_6a3f1d:
pop edi
pop esi
ret 4
loc_6a3f22:
jge short loc_6a3f41
and dword ptr [esi + 038Ch], 0FFF7FFFFh
mov dword ptr [esi + 08A4h], 03F800000h
mov byte ptr [esi + 048Ah], 0
jmp short loc_6a3eeb
loc_6a3f41:
cmp dword ptr [esi + 08A4h], 03F800000h
jne short loc_6a3fc0
mov al, byte ptr [esi + 048Ah]
test al, al
jle short loc_6a3fc0
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 018h
je short loc_6a3fa1
test edi, edi
je short loc_6a3eeb
mov ecx, edi
call near ptr _ZN4CPad14GetCarGunFiredEv
test ax, ax
je near ptr loc_6a3eeb
mov ecx, edi
call near ptr _ZN4CPad11GetLookLeftEv
test al, al
jne near ptr loc_6a3eeb
mov ecx, edi
call near ptr _ZN4CPad12GetLookRightEv
test al, al
jne near ptr loc_6a3eeb
mov ecx, edi
call near ptr _ZN4CPad19GetLookBehindForCarEv
test al, al
jne near ptr loc_6a3eeb
loc_6a3fa1:
mov al, byte ptr [esi + 048Ah]
cmp al, 065h
mov dword ptr [esi + 08A4h], 0B58637BDh
jge near ptr loc_6a3eeb
dec al
jmp near ptr loc_6a3ee5
loc_6a3fc0:
fld dword ptr [esi + 08A4h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp near ptr loc_6a4075
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871084]
fsubr dword ptr [esi + 08A4h]
fst dword ptr [esi + 08A4h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_6a402d
mov al, byte ptr [esi + 048Ah]
test al, al
mov dword ptr [esi + 08A4h], 0358637BDh
jne short loc_6a402d
and dword ptr [esi + 038Ch], 0FFF7FFFFh
push 0Fh
mov ecx, esi
call near ptr _ZN8CVehicle13RemoveUpgradeEi
mov dword ptr [esi + 08A4h], 03F800000h
loc_6a402d:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6a4064
fld dword ptr [esi + 049Ch]
push ecx
fabs
mov ecx, esi
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr CAutomobile__createNitroParticles
pop edi
pop esi
ret 4
loc_6a4064:
push 03F000000h
mov ecx, esi
call near ptr CAutomobile__createNitroParticles
pop edi
pop esi
ret 4
loc_6a4075:
fld dword ptr ds:[fOne]
fsub dword ptr [esi + 049Ch]
fld dword ptr ds:[unk_858c84]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6a4098
fstp st(0)
fld dword ptr ds:[unk_858c84]
loc_6a4098:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871088]
fmulp st(1), st(0)
fadd dword ptr [esi + 08A4h]
fst dword ptr [esi + 08A4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6a40c9
mov dword ptr [esi + 08A4h], 03F800000h
loc_6a40c9:
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esi + 08A4h]
mov ecx, esi
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr CAutomobile__createNitroParticles
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
