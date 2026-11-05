.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats15m_WeaponCounterE:byte
extern _ZN6CStats21m_LastWeaponTypeFiredE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_b78e20:byte
extern unk_b78f40:byte
extern unk_b78fc8:byte
public _ZN6CStats24UpdateStatsWhenWeaponHitEi
public loc_55ced7
public loc_55cee1
public loc_55cf3e
public loc_55cf54
public loc_55cf82
public loc_55cf90
.text segment byte public use32 'CODE'
_ZN6CStats24UpdateStatsWhenWeaponHitEi:
push ecx
mov eax, dword ptr [esp + 8]
push esi
push edi
push eax
call near ptr _ZN11CWeaponInfo17GetSkillStatIndexE11eWeaponType
mov esi, eax
add esp, 4
cmp si, 052h
lea edi, [esi - 045h]
jae short loc_55ced7
movzx ecx, si
fld dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55cee1
loc_55ced7:
movzx edx, si
fild dword ptr [edx*4 + unk_b78e20]
loc_55cee1:
fstp dword ptr [esp + 8]
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne near ptr loc_55cf90
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jp near ptr loc_55cf90
mov eax, dword ptr [edi*4 + unk_b78f40]
push ebx
lea ebx, [edi*4 + unk_b78f40]
push eax
push esi
call near ptr _ZN6CStats13IncrementStatEtf
mov eax, dword ptr ds:[_ZN6CStats21m_LastWeaponTypeFiredE]
add esp, 8
cmp eax, edi
je short loc_55cf3e
pop ebx
mov dword ptr ds:[_ZN6CStats21m_LastWeaponTypeFiredE], edi
pop edi
mov dword ptr ds:[_ZN6CStats15m_WeaponCounterE], 0
pop esi
pop ecx
ret
loc_55cf3e:
mov ecx, dword ptr ds:[_ZN6CStats15m_WeaponCounterE]
fild dword ptr ds:[_ZN6CStats15m_WeaponCounterE]
test ecx, ecx
jge short loc_55cf54
fadd dword ptr ds:[unk_858c54]
loc_55cf54:
fcom dword ptr [edi*4 + unk_b78fc8]
fnstsw ax
test ah, 041h
jne short loc_55cf82
fmul dword ptr [ebx]
push ecx
fstp dword ptr [esp]
push esi
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 0Ch
pop ebx
pop edi
mov dword ptr ds:[_ZN6CStats15m_WeaponCounterE], 0
pop esi
pop ecx
ret
loc_55cf82:
mov eax, dword ptr ds:[_ZN6CStats15m_WeaponCounterE]
fstp st(0)
inc eax
mov dword ptr ds:[_ZN6CStats15m_WeaponCounterE], eax
pop ebx
loc_55cf90:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
