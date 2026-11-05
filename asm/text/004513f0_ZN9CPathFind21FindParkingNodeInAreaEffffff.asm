.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern unk_858c48:byte
extern unk_977b9c:byte
public _ZN9CPathFind21FindParkingNodeInAreaEffffff
public loc_451420
public loc_451440
public loc_4514fd
public loc_451526
public loc_45152d
public loc_45152f
public loc_451545
public loc_451573
public loc_45158c
public loc_4515af
.text segment byte public use32 'CODE'
_ZN9CPathFind21FindParkingNodeInAreaEffffff:
sub esp, 048h
push ebx
push ebp
mov ebp, dword ptr [esp + 030h]
xor edx, edx
xor bl, bl
push edi
mov edi, dword ptr [esp + 030h]
add ecx, 0804h
mov dword ptr [esp + 010h], edx
mov byte ptr [esp + 0Fh], bl
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], 040h
push esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_451420:
mov esi, dword ptr [ecx]
test esi, esi
je near ptr loc_451545
mov eax, dword ptr [ecx + 08C0h]
test eax, eax
jle near ptr loc_451545
mov dword ptr [esp + 018h], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_451440:
movsx eax, word ptr [esi + 8]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 060h]
fnstsw ax
test ah, 041h
jne near ptr loc_45152d
fcomp dword ptr [esp + 064h]
fnstsw ax
test ah, 5
jp near ptr loc_45152f
movsx ecx, word ptr [esi + 0Ah]
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 068h]
fnstsw ax
test ah, 041h
jne near ptr loc_45152d
fcomp dword ptr [esp + 06Ch]
fnstsw ax
test ah, 5
jp near ptr loc_45152f
movsx eax, word ptr [esi + 0Ch]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 070h]
fnstsw ax
test ah, 041h
jne short loc_45152d
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 5
jp short loc_45152f
mov cl, byte ptr [esi + 01Ah]
and cl, 0F0h
cmp cl, 020h
jne short loc_45152f
test edx, edx
jne short loc_4514fd
lea edx, [esp + 040h]
push edx
mov ecx, esi
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 030h], eax
mov bl, 1
loc_4514fd:
cmp edx, dword ptr ds:[unk_977b9c]
jne short loc_451526
lea ecx, [esp + 04Ch]
push ecx
mov ecx, esi
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax + 8]
mov edi, dword ptr [eax]
mov ebp, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esp + 014h]
mov byte ptr [esp + 013h], 1
loc_451526:
inc edx
mov dword ptr [esp + 014h], edx
jmp short loc_45152f
loc_45152d:
fstp st(0)
loc_45152f:
mov eax, dword ptr [esp + 018h]
add esi, 01Ch
dec eax
mov dword ptr [esp + 018h], eax
jne near ptr loc_451440
mov ecx, dword ptr [esp + 01Ch]
loc_451545:
mov eax, dword ptr [esp + 020h]
add ecx, 4
dec eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], eax
jne near ptr loc_451420
mov eax, dword ptr ds:[unk_977b9c]
inc eax
xor ecx, ecx
cmp eax, edx
mov dword ptr ds:[unk_977b9c], eax
pop esi
jl short loc_451573
mov dword ptr ds:[unk_977b9c], ecx
loc_451573:
test bl, bl
jne short loc_45158c
mov eax, dword ptr [esp + 058h]
pop edi
pop ebp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
pop ebx
add esp, 048h
ret 01Ch
loc_45158c:
mov al, byte ptr [esp + 0Fh]
test al, al
mov eax, dword ptr [esp + 058h]
mov ecx, eax
je short loc_4515af
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx], edi
pop edi
mov dword ptr [ecx + 4], ebp
pop ebp
mov dword ptr [ecx + 8], edx
pop ebx
add esp, 048h
ret 01Ch
loc_4515af:
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
pop edi
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 028h]
pop ebp
mov dword ptr [ecx + 8], edx
pop ebx
add esp, 048h
ret 01Ch
db 090h,090h,090h,090h
.text ends
end
