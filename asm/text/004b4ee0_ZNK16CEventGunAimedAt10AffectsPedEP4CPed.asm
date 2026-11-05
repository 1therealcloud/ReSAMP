.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5f7f40:near
extern sub_600c60:near
extern sub_6d1bd0:near
public _ZNK16CEventGunAimedAt10AffectsPedEP4CPed
public loc_4b4f29
public loc_4b4f40
public loc_4b4f43
public loc_4b4f9e
public loc_4b4fba
public loc_4b4fc1
.text segment byte public use32 'CODE'
_ZNK16CEventGunAimedAt10AffectsPedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4b4fc1
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b4f29
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0259h
je near ptr loc_4b4fc1
loc_4b4f29:
mov eax, dword ptr [edi + 014h]
test eax, eax
je near ptr loc_4b4fc1
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4b4f40
lea eax, [ecx + 030h]
jmp short loc_4b4f43
loc_4b4f40:
add eax, 4
loc_4b4f43:
mov ecx, dword ptr [esi + 047Ch]
push eax
call near ptr sub_600c60
test al, al
je short loc_4b4fc1
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b4fc1
mov eax, dword ptr [edi + 014h]
push eax
push esi
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_4b4fc1
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4b4f9e
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_4b4f9e
push esi
call near ptr sub_6d1bd0
test al, al
je short loc_4b4f9e
mov ecx, dword ptr [esi + 058Ch]
mov eax, dword ptr [ecx + 0460h]
test eax, eax
jne short loc_4b4fc1
loc_4b4f9e:
cmp dword ptr [esi + 0598h], 6
jne short loc_4b4fba
push -1
call near ptr _Z13FindPlayerPedi
push eax
push esi
push 016h
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 010h
loc_4b4fba:
pop edi
mov al, 1
pop esi
ret 4
loc_4b4fc1:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
