.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CGameLogic33DoWeaponStuffAtStartOf2PlayerGameEb:near
extern _ZN10CGameLogic9ClearSkipEb:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17RemoveWeaponAnimsEif:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CDarkel10WeaponTypeE:byte
extern _ZN7CDarkel11KillsNeededE:byte
extern _ZN7CDarkel11ModelToKillE:byte
extern _ZN7CDarkel12ModelToKill2E:byte
extern _ZN7CDarkel12ModelToKill3E:byte
extern _ZN7CDarkel12ModelToKill4E:byte
extern _ZN7CDarkel12PreviousTimeE:byte
extern _ZN7CDarkel13bNeedHeadShotE:byte
extern _ZN7CDarkel13pStartMessageE:byte
extern _ZN7CDarkel17TimeOfFrenzyStartE:byte
extern _ZN7CDarkel17bProperKillFrenzyE:byte
extern _ZN7CDarkel21AmmoInterruptedWeaponE:byte
extern _ZN7CDarkel21InterruptedWeaponTypeE:byte
extern _ZN7CDarkel25bStandardSoundAndMessagesE:byte
extern _ZN7CDarkel29InterruptedWeaponTypeSelectedE:byte
extern _ZN7CDarkel6StatusE:byte
extern _ZN7CDarkel9TimeLimitE:byte
extern aPage_00:byte
public _ZN7CDarkel11StartFrenzyE11eWeaponTypeitiPtiiibb
public loc_43d3cc
public loc_43d3ea
public loc_43d3f3
public loc_43d45e
public loc_43d465
public loc_43d555
public loc_43d557
public loc_43d59e
public loc_43d640
public loc_43d665
public loc_43d690
.text segment byte public use32 'CODE'
_ZN7CDarkel11StartFrenzyE11eWeaponTypeitiPtiiibb:
push esi
push edi
push 0
call near ptr _ZN10CGameLogic9ClearSkipEb
mov edi, dword ptr [esp + 010h]
add esp, 4
cmp edi, 034h
mov esi, 01Ch
je short loc_43d3cc
mov esi, edi
loc_43d3cc:
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je short loc_43d3ea
push 0
mov word ptr ds:[_ZN7CDarkel6StatusE], 4
call near ptr _ZN10CGameLogic33DoWeaponStuffAtStartOf2PlayerGameEb
add esp, 4
jmp short loc_43d3f3
loc_43d3ea:
mov word ptr ds:[_ZN7CDarkel6StatusE], 1
loc_43d3f3:
movzx eax, word ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
mov dword ptr ds:[_ZN7CDarkel11ModelToKillE], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr ds:[_ZN7CDarkel11KillsNeededE], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr ds:[_ZN7CDarkel12ModelToKill2E], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr ds:[_ZN7CDarkel12ModelToKill4E], ecx
push offset aPage_00
mov ecx, offset TheText
mov dword ptr ds:[_ZN7CDarkel10WeaponTypeE], edi
mov dword ptr ds:[_ZN7CDarkel12ModelToKill3E], eax
mov dword ptr ds:[_ZN7CDarkel13pStartMessageE], edx
call near ptr _ZN5CText3GetEPKc
cmp dword ptr ds:[_ZN7CDarkel13pStartMessageE], eax
jne short loc_43d45e
mov dword ptr ds:[_ZN7CDarkel13pStartMessageE], 0
mov byte ptr ds:[_ZN7CDarkel17bProperKillFrenzyE], 1
jmp short loc_43d465
loc_43d45e:
mov byte ptr ds:[_ZN7CDarkel17bProperKillFrenzyE], 0
loc_43d465:
mov al, byte ptr [esp + 02Ch]
mov cl, byte ptr [esp + 030h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr ds:[_ZN7CDarkel25bStandardSoundAndMessagesE], al
mov byte ptr ds:[_ZN7CDarkel13bNeedHeadShotE], cl
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE], edx
mov eax, 010624DD3h
imul ecx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp esi, 02Fh
mov dword ptr ds:[_ZN7CDarkel9TimeLimitE], ecx
mov dword ptr ds:[_ZN7CDarkel12PreviousTimeE], edx
jge near ptr loc_43d690
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
push 0C47A0000h
push eax
push -1
mov dword ptr ds:[_ZN7CDarkel29InterruptedWeaponTypeSelectedE], eax
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed17RemoveWeaponAnimsEif
push 1
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edi, dword ptr [eax + 014h]
push -1
imul edi, edi, 01Ch
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [edi + eax*1 + 05A0h]
lea eax, [edi + eax*1 + 05A0h]
push 1
push esi
mov dword ptr ds:[_ZN7CDarkel21InterruptedWeaponTypeE], edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edi, dword ptr [eax + 014h]
push -1
imul edi, edi, 01Ch
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [edi + eax*1 + 05ACh]
mov dword ptr ds:[_ZN7CDarkel21AmmoInterruptedWeaponE], eax
mov eax, dword ptr ds:[_ZN7CDarkel21InterruptedWeaponTypeE]
add esp, 018h
test eax, eax
je short loc_43d555
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 8
call near ptr _ZN14CBaseModelInfo6AddRefEv
loc_43d555:
xor edi, edi
loc_43d557:
push edi
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_43d59e
push 1
push 07530h
push esi
push edi
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push esi
push edi
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
push esi
push edi
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
loc_43d59e:
inc edi
cmp edi, 2
jl short loc_43d557
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_43d690
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
movsx edx, byte ptr [eax + 020h]
add esp, 4
push edx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed16SetCurrentWeaponEi
push -1
call near ptr _Z13FindPlayerPedi
push -1
mov esi, eax
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx edx, word ptr [eax + 020h]
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05ACh]
add esp, 010h
cmp ecx, edx
push -1
jge short loc_43d640
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
add esp, 4
imul ecx, ecx, 01Ch
mov esi, dword ptr [ecx + eax*1 + 05ACh]
jmp short loc_43d665
loc_43d640:
call near ptr _Z13FindPlayerPedi
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx esi, word ptr [eax + 020h]
add esp, 0Ch
loc_43d665:
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
push -1
mov dword ptr [ecx + eax*1 + 05A8h], esi
call near ptr _Z13FindPlayerPedi
add esp, 8
pop edi
mov ecx, eax
pop esi
jmp near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
loc_43d690:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
