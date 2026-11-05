.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZNK4CPed8IsPlayerEv:near
public CWorld__clearPedsFromArea
public loc_566810
public loc_566851
public loc_566854
public loc_5668cb
public loc_5668e0
.text segment byte public use32 'CODE'
CWorld__clearPedsFromArea:
sub esp, 010h
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov eax, dword ptr [ebx + 8]
push edi
xor edi, edi
test eax, eax
mov dword ptr [esp + 8], eax
jle near ptr loc_5668e0
push ebp
push esi
xor ebp, ebp
loc_566810:
mov eax, dword ptr [ebx + 4]
cmp byte ptr [edi + eax*1], 0
js near ptr loc_5668cb
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_5668cb
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_5668cb
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je near ptr loc_5668cb
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_566851
add eax, 030h
jmp short loc_566854
loc_566851:
lea eax, [esi + 4]
loc_566854:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], edx
fnstsw ax
test ah, 1
jne short loc_5668cb
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jp short loc_5668cb
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 1
jne short loc_5668cb
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jp short loc_5668cb
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 1
jne short loc_5668cb
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jp short loc_5668cb
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_5668cb:
mov eax, dword ptr [esp + 010h]
inc edi
add ebp, 07C4h
cmp edi, eax
jl near ptr loc_566810
pop esi
pop ebp
loc_5668e0:
pop edi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
