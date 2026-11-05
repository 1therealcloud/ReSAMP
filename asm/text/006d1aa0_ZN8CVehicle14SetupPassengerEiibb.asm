.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
public _ZN8CVehicle14SetupPassengerEiibb
public loc_6d1acc
public loc_6d1ace
public loc_6d1ad8
public loc_6d1ae0
public loc_6d1afa
public loc_6d1b4b
public loc_6d1b5a
public loc_6d1b88
public loc_6d1b92
public loc_6d1bbf
public loc_6d1bc5
public loc_6d1bc8
.text segment byte public use32 'CODE'
_ZN8CVehicle14SetupPassengerEiibb:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + ebp*4 + 0464h]
xor esi, esi
test eax, eax
jne near ptr loc_6d1bc8
mov ax, word ptr [edi + 022h]
xor dl, dl
cmp ax, 01A4h
je short loc_6d1acc
cmp ax, 01B6h
jne short loc_6d1ace
loc_6d1acc:
mov dl, 1
loc_6d1ace:
xor cl, cl
cmp ax, 0199h
jne short loc_6d1ad8
mov cl, 1
loc_6d1ad8:
test dl, dl
jne short loc_6d1ae0
test cl, cl
je short loc_6d1afa
loc_6d1ae0:
test ebp, ebp
jne short loc_6d1afa
mov eax, dword ptr [edi + 0464h]
push eax
mov ecx, edi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
pop edi
mov eax, esi
pop esi
pop ebp
ret 010h
loc_6d1afa:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push ebx
mov ebx, dword ptr [esp + 018h]
push ecx
push edx
push ebp
push ebx
push 0
push edi
call near ptr _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb
mov esi, eax
movsx ecx, word ptr [esi + 022h]
mov eax, dword ptr [esi + 0598h]
add esp, 018h
cmp eax, 012h
mov dword ptr [esp + 014h], ecx
je near ptr loc_6d1bc5
cmp eax, 013h
je near ptr loc_6d1bc5
cmp eax, 6
je near ptr loc_6d1bc5
cmp eax, 7
jl short loc_6d1b4b
cmp eax, 010h
jle short loc_6d1bc5
loc_6d1b4b:
cmp eax, 014h
jne short loc_6d1b5a
cmp ebx, 0Eh
jl short loc_6d1b5a
cmp ebx, 017h
jle short loc_6d1bc5
loc_6d1b5a:
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_6d1b88
movsx eax, word ptr [eax + 022h]
cmp eax, ecx
jne short loc_6d1b88
push esi
mov ecx, edi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
pop ebx
xor esi, esi
pop edi
mov eax, esi
pop esi
pop ebp
ret 010h
loc_6d1b88:
test ebp, ebp
jle short loc_6d1bc5
lea ebx, [edi + 0464h]
loc_6d1b92:
mov eax, dword ptr [ebx]
test eax, eax
je short loc_6d1bbf
test esi, esi
je short loc_6d1bbf
cmp eax, esi
je short loc_6d1bbf
movsx edx, word ptr [eax + 022h]
cmp edx, ecx
jne short loc_6d1bbf
push esi
mov ecx, edi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
mov ecx, dword ptr [esp + 018h]
add esp, 4
xor esi, esi
loc_6d1bbf:
add ebx, 4
dec ebp
jne short loc_6d1b92
loc_6d1bc5:
pop ebx
mov eax, esi
loc_6d1bc8:
pop edi
pop esi
pop ebp
ret 010h
db 090h,090h
.text ends
end
