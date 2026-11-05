.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN16CEventGunAimedAtC2EP4CPed:near
extern _ZN16CEventGunAimedAtD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CEventnwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN6CWorld20ResetLineTestOptionsEv:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_60b650:near
extern fZero:byte
extern sub_5f7f40:near
extern sub_600c60:near
extern unk_b6f081:byte
extern unk_b6f32c:byte
extern unk_b6f338:byte
public _ZN10CPlayerPed27Compute3rdPersonMouseTargetEb
public loc_60b6b6
public loc_60b6b9
public loc_60b70d
public loc_60b7c1
public loc_60b7ff
public loc_60b859
public loc_60b880
public loc_60b88a
public loc_60b903
public loc_60b906
public loc_60b935
public loc_60b945
public loc_60b972
public loc_60b9ba
public loc_60b9bc
public loc_60b9fb
public loc_60ba3a
public loc_60ba5c
.text segment byte public use32 'CODE'
_ZN10CPlayerPed27Compute3rdPersonMouseTargetEb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_60b650
push eax
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
mov dword ptr fs:[0], esp
sub esp, 074h
push ebp
push esi
xor ebp, ebp
test al, al
push edi
mov esi, ecx
je near ptr loc_60ba3a
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov edi, dword ptr [eax + esi*1 + 05A0h]
lea eax, [eax + esi*1 + 05A0h]
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
mov dword ptr [esp + 0Ch], ecx
je short loc_60b6b6
add eax, 030h
jmp short loc_60b6b9
loc_60b6b6:
lea eax, [esi + 4]
loc_60b6b9:
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 02Ch], ecx
mov cl, byte ptr [esp + 090h]
test cl, cl
mov dword ptr [esp + 030h], edx
je short loc_60b70d
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_
jmp near ptr loc_60b7ff
loc_60b70d:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
lea edx, [eax + unk_b6f338]
mov ecx, dword ptr [edx]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], edx
lea eax, [eax + unk_b6f32c]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [esp + 030h]
mov ecx, dword ptr [eax]
fld dword ptr [esp + 020h]
mov edx, dword ptr [eax + 4]
fsub dword ptr [esp + 02Ch]
mov eax, dword ptr [eax + 8]
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], edx
fsub dword ptr [esp + 028h]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ecx
fmul st(0), st(2)
fld dword ptr [esp + 018h]
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_60b7c1
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fxch st(2)
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fld dword ptr [esp + 020h]
fsub st(0), st(2)
fstp dword ptr [esp + 020h]
fstp st(1)
fld dword ptr [esp + 024h]
fsub st(0), st(1)
fstp dword ptr [esp + 024h]
loc_60b7c1:
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
loc_60b7ff:
push 0
push 0
push 0
push 0
push 0
push 1
push 0
push 0
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 048h]
push ecx
mov dword ptr [esp + 03Ch], 0
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], esi
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 1
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
je short loc_60b859
mov ecx, dword ptr [esp + 0Ch]
cmp ecx, esi
mov edi, ecx
je short loc_60b859
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_60b859
mov ebp, edi
loc_60b859:
call near ptr _ZN6CWorld20ResetLineTestOptionsEv
test ebp, ebp
je near ptr loc_60ba3a
mov ecx, dword ptr [esi + 079Ch]
cmp ebp, ecx
lea edi, [esi + 079Ch]
je short loc_60b88a
test ecx, ecx
je short loc_60b880
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_60b880:
push edi
mov ecx, ebp
mov dword ptr [edi], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_60b88a:
movsx eax, byte ptr [esi + 0718h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul eax, eax, 01Ch
add edx, 03E8h
mov dword ptr [esi + 07A0h], edx
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 8
test ecx, ecx
je near ptr loc_60ba5c
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov edi, dword ptr [ecx + esi*1 + 05A0h]
lea eax, [ecx + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov cl, byte ptr [eax + 018h]
add esp, 8
test cl, 1
je near ptr loc_60ba5c
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60b903
add eax, 030h
jmp short loc_60b906
loc_60b903:
lea eax, [esi + 4]
loc_60b906:
mov ecx, dword ptr [ebp + 047Ch]
push eax
call near ptr sub_600c60
test al, al
je near ptr loc_60ba5c
mov eax, dword ptr [ebp + 047Ch]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
jne short loc_60b935
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_60b935
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_60b945
loc_60b935:
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0259h
je near ptr loc_60ba5c
loc_60b945:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 017h
je short loc_60b972
push 0
push 0
push 0
push 03F800000h
push 0
push 0B0h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_60b972:
push ebp
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
mov edi, eax
test edi, edi
push esi
je short loc_60b9fb
push ebp
call near ptr sub_5f7f40
add esp, 8
test al, al
jne near ptr loc_60ba5c
push 018h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 088h], 0
je short loc_60b9ba
push esi
mov ecx, eax
call near ptr _ZN16CEventGunAimedAtC2EP4CPed
jmp short loc_60b9bc
loc_60b9ba:
xor eax, eax
loc_60b9bc:
push eax
or esi, 0FFFFFFFFh
push ebp
lea ecx, [esp + 030h]
mov dword ptr [esp + 090h], esi
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 028h]
push ecx
lea ecx, [edi + 030h]
mov dword ptr [esp + 08Ch], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 028h]
mov dword ptr [esp + 088h], esi
call near ptr _ZN16CEventGroupEventD2Ev
jmp short loc_60ba5c
loc_60b9fb:
lea ecx, [esp + 040h]
call near ptr _ZN16CEventGunAimedAtC2EP4CPed
mov eax, dword ptr [ebp + 047Ch]
push 0
lea edx, [esp + 040h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 090h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 088h], 0FFFFFFFFh
call near ptr _ZN16CEventGunAimedAtD2Ev
jmp short loc_60ba5c
loc_60ba3a:
mov eax, dword ptr [esi + 079Ch]
test eax, eax
je short loc_60ba5c
mov eax, dword ptr [esi + 07A0h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae short loc_60ba5c
mov dword ptr [esi + 079Ch], 0
loc_60ba5c:
mov ecx, dword ptr [esp + 080h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 080h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
