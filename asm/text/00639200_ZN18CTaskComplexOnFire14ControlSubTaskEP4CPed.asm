.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler12RegisterKillEPK4CPedPK7CEntity11eWeaponTypeb:near
extern _ZN13CLocalisation10PedsOnFireEv:near
extern _ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZNK18CTaskComplexOnFire13CreateSubTaskEi:near
public _ZN18CTaskComplexOnFire14ControlSubTaskEP4CPed
public loc_639229
public loc_639264
public loc_639282
public loc_6392f8
.text segment byte public use32 'CODE'
_ZN18CTaskComplexOnFire14ControlSubTaskEP4CPed:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 040h]
push edi
mov edi, ecx
mov ebp, dword ptr [edi + 8]
xor ebx, ebx
test ah, 1
je short loc_639229
mov ecx, dword ptr [esi + 0730h]
cmp ecx, ebx
je short loc_639229
call near ptr _ZN5CFire10ExtinguishEv
loc_639229:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Fh
jne near ptr loc_6392f8
cmp dword ptr [esi + 0730h], ebx
jne short loc_639264
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
push ebx
push 1
push esi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_6392f8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret 4
loc_639264:
call near ptr _ZN13CLocalisation10PedsOnFireEv
test al, al
je short loc_639282
push ebx
push ebx
push ebx
push 03DCCCCCDh
push ebx
push 015Ah
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_639282:
lea eax, [esp + 010h]
push eax
push esi
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov byte ptr [esp + 020h], bl
mov byte ptr [esp + 021h], bl
mov byte ptr [esp + 022h], bl
mov byte ptr [esp + 023h], bl
call near ptr _ZN18CTaskComplexOnFire17ComputeFireDamageEP4CPedR18CPedDamageResponse
mov al, byte ptr [esp + 020h]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
je short loc_6392f8
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
push ebx
push 1
push esi
call dword ptr [edx + 018h]
test al, al
je short loc_6392f8
push 0D9h
mov ecx, edi
call near ptr _ZNK18CTaskComplexOnFire13CreateSubTaskEi
mov edi, eax
mov eax, dword ptr [esi + 0730h]
mov ecx, dword ptr [eax + 014h]
push ebx
push 012h
push ecx
push esi
call near ptr _ZN13CEventHandler12RegisterKillEPK4CPedPK7CEntity11eWeaponTypeb
add esp, 010h
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
loc_6392f8:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
