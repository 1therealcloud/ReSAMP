.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
extern _ZNK4CPed7IsAliveEv:near
public _ZNK20CEventVehicleToSteal10AffectsPedEP4CPed
public loc_4af7a4
public loc_4af7d9
public loc_4af7e0
public loc_4af7f6
public loc_4af806
public loc_4af810
.text segment byte public use32 'CODE'
_ZNK20CEventVehicleToSteal10AffectsPedEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4af7d9
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_4af7d9
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 047Ch]
add esp, 4
push 02BDh
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
je short loc_4af7a4
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
jne short loc_4af7d9
loc_4af7a4:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 058Ch]
add esp, 4
cmp ecx, edx
jne short loc_4af7e0
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne short loc_4af7d9
push 0
call near ptr _ZN4CPad6GetPadEi
mov cl, byte ptr [eax + 010Eh]
add esp, 4
test cl, 020h
je short loc_4af7e0
loc_4af7d9:
pop edi
xor al, al
pop esi
ret 4
loc_4af7e0:
mov eax, dword ptr [edi + 0598h]
cmp eax, 014h
jne short loc_4af7f6
mov edx, dword ptr [edi + 058Ch]
cmp edx, dword ptr [esi + 0Ch]
jne short loc_4af806
loc_4af7f6:
cmp eax, 6
jne short loc_4af810
mov eax, dword ptr [esi + 0Ch]
cmp eax, dword ptr [edi + 058Ch]
jne short loc_4af810
loc_4af806:
pop edi
mov eax, 1
pop esi
ret 4
loc_4af810:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
