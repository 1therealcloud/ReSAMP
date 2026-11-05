.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:near
extern _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi:near
public _ZNK12CEventDamage19ReportCriminalEventEP4CPed
public loc_4b34a1
public loc_4b34b2
public loc_4b34c7
public loc_4b34d8
public loc_4b34f0
public loc_4b3513
public loc_4b3521
public loc_4b3533
public loc_4b3541
public loc_4b3564
public loc_4b3572
public loc_4b357b
public loc_4b357e
public loc_4b3587
public loc_4b3598
public loc_4b3599
.text segment byte public use32 'CODE'
_ZNK12CEventDamage19ReportCriminalEventEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 01Ch]
test al, al
je near ptr loc_4b3599
mov eax, dword ptr [esi + 014h]
test eax, eax
je near ptr loc_4b3599
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi
mov byte ptr [esp + 010h], al
mov eax, dword ptr [esi + 01Ch]
add esp, 4
cmp eax, 9
jg short loc_4b34d8
mov eax, dword ptr [edi + 0598h]
mov esi, dword ptr [esi + 014h]
cmp eax, 6
mov eax, dword ptr [esi + 014h]
jne short loc_4b34b2
test eax, eax
je short loc_4b34a1
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
add eax, 030h
push eax
push 3
jmp near ptr loc_4b3587
loc_4b34a1:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
lea eax, [esi + 4]
push eax
push 3
jmp near ptr loc_4b3587
loc_4b34b2:
test eax, eax
je short loc_4b34c7
mov edx, dword ptr [esp + 0Ch]
push edx
push edi
add eax, 030h
push eax
push 2
jmp near ptr loc_4b3587
loc_4b34c7:
mov edx, dword ptr [esp + 0Ch]
push edx
push edi
lea eax, [esi + 4]
push eax
push 2
jmp near ptr loc_4b3587
loc_4b34d8:
cmp eax, 028h
jle short loc_4b3541
cmp eax, 029h
je short loc_4b3541
cmp eax, 031h
je short loc_4b34f0
cmp eax, 032h
jne near ptr loc_4b3598
loc_4b34f0:
mov eax, dword ptr [edi + 0598h]
mov esi, dword ptr [esi + 014h]
cmp eax, 6
mov eax, dword ptr [esi + 014h]
jne short loc_4b3521
test eax, eax
je short loc_4b3513
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
add eax, 030h
push eax
push 0Bh
jmp short loc_4b3587
loc_4b3513:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
lea eax, [esi + 4]
push eax
push 0Bh
jmp short loc_4b3587
loc_4b3521:
test eax, eax
je short loc_4b3533
mov edx, dword ptr [esp + 0Ch]
push edx
push edi
add eax, 030h
push eax
push 0Ah
jmp short loc_4b3587
loc_4b3533:
mov edx, dword ptr [esp + 0Ch]
push edx
push edi
lea eax, [esi + 4]
push eax
push 0Ah
jmp short loc_4b3587
loc_4b3541:
mov eax, dword ptr [edi + 0598h]
mov esi, dword ptr [esi + 014h]
cmp eax, 6
mov eax, dword ptr [esi + 014h]
jne short loc_4b3572
test eax, eax
je short loc_4b3564
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
add eax, 030h
push eax
push 5
jmp short loc_4b3587
loc_4b3564:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
lea eax, [esi + 4]
push eax
push 5
jmp short loc_4b3587
loc_4b3572:
test eax, eax
je short loc_4b357b
add eax, 030h
jmp short loc_4b357e
loc_4b357b:
lea eax, [esi + 4]
loc_4b357e:
mov edx, dword ptr [esp + 0Ch]
push edx
push edi
push eax
push 4
loc_4b3587:
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, eax
add esp, 4
call near ptr _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
loc_4b3598:
pop edi
loc_4b3599:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
