.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:near
extern _ZNK4CPed8IsPlayerEv:near
public CEvent_85B2E0__m20
public loc_4b4eb6
public loc_4b4eb9
public loc_4b4ed0
public loc_4b4ed1
.text segment byte public use32 'CODE'
CEvent_85B2E0__m20:
push edi
mov edi, ecx
mov eax, dword ptr [edi]
call dword ptr [eax + 01Ch]
test al, al
je short loc_4b4ed1
push esi
mov esi, dword ptr [esp + 0Ch]
cmp dword ptr [esi + 0598h], 6
jne short loc_4b4ed0
mov ecx, dword ptr [edi + 030h]
test ecx, ecx
je short loc_4b4ed0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b4ed0
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4b4eb6
add eax, 030h
jmp short loc_4b4eb9
loc_4b4eb6:
lea eax, [esi + 4]
loc_4b4eb9:
push 0
push esi
push eax
push 5
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
loc_4b4ed0:
pop esi
loc_4b4ed1:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
