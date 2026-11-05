.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858628:byte
public CEventVehicleOnFire__m14
public loc_4b4fe0
public loc_4b4ffe
public loc_4b5039
public loc_4b5040
public loc_4b504b
public loc_4b505a
public loc_4b505d
public loc_4b5069
public loc_4b506c
public loc_4b509f
.text segment byte public use32 'CODE'
CEventVehicleOnFire__m14:
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
jne short loc_4b4fe0
xor al, al
pop edi
ret 4
loc_4b4fe0:
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_4b4ffe
mov edx, dword ptr [esi + 046Ch]
test dh, 1
je short loc_4b4ffe
cmp eax, ecx
jne short loc_4b5039
loc_4b4ffe:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b5039
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b5039
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_4b5040
push esi
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
jne short loc_4b5040
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4b504b
loc_4b5039:
pop esi
xor al, al
pop edi
ret 4
loc_4b5040:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_4b509f
loc_4b504b:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4b505a
add ecx, 030h
jmp short loc_4b505d
loc_4b505a:
lea ecx, [eax + 4]
loc_4b505d:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4b5069
add eax, 030h
jmp short loc_4b506c
loc_4b5069:
lea eax, [esi + 4]
loc_4b506c:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_4b5039
loc_4b509f:
pop esi
mov al, 1
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
