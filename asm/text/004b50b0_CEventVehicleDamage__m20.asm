.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:near
extern _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi:near
public CEventVehicleDamage__m20
public loc_4b50f5
public loc_4b50f8
public loc_4b5112
public loc_4b5113
.text segment byte public use32 'CODE'
CEventVehicleDamage__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 01Ch]
test al, al
je short loc_4b5113
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_4b5113
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi
mov byte ptr [esp + 010h], al
mov eax, dword ptr [edi + 0598h]
add esp, 4
cmp eax, 6
jne short loc_4b5112
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4b50f5
lea eax, [ecx + 030h]
jmp short loc_4b50f8
loc_4b50f5:
add eax, 4
loc_4b50f8:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push edi
push eax
push 8
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
loc_4b5112:
pop edi
loc_4b5113:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
