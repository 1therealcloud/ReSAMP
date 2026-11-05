.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
public sub_5f87a0
public loc_5f87d9
public loc_5f87f3
public loc_5f8850
public loc_5f8874
public loc_5f8887
public loc_5f8893
public loc_5f88b0
public loc_5f88bc
public loc_5f88c8
public loc_5f88c9
.text segment byte public use32 'CODE'
sub_5f87a0:
push esi
push -1
mov esi, ecx
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 4
test cl, 4
je near ptr loc_5f88c9
mov eax, dword ptr [esi + 4]
push edi
mov edi, dword ptr [esi]
add edi, 8
test eax, eax
je short loc_5f87d9
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 4]
cmp eax, 04Dh
je near ptr loc_5f88c8
loc_5f87d9:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5f87f3
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 4]
cmp eax, 036h
je near ptr loc_5f88c8
loc_5f87f3:
mov edi, dword ptr [edi + 020h]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, edi
je short loc_5f8850
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_5f88c8
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 028h]
test eax, eax
je near ptr loc_5f88c8
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne near ptr loc_5f88c8
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je near ptr loc_5f88c8
mov edi, dword ptr [eax + 028h]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_5f88c8
loc_5f8850:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_5f88c8
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov ecx, dword ptr [esi + 0294h]
test ecx, ecx
mov dword ptr [esi + 4], 0
je short loc_5f8874
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f8874:
push ebx
mov dword ptr [esi + 0294h], 0
lea edi, [esi + 010h]
mov ebx, 8
loc_5f8887:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5f8893
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5f8893:
mov dword ptr [edi], 0
add edi, 014h
dec ebx
jne short loc_5f8887
add esi, 0B0h
mov edi, 8
pop ebx
jmp short loc_5f88b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f88b0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f88bc
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f88bc:
mov dword ptr [esi], 0
add esi, 014h
dec edi
jne short loc_5f88b0
loc_5f88c8:
pop edi
loc_5f88c9:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
