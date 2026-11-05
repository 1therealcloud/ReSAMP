.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern _ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb:near
extern _ZN9CPathFind26ThisNodeHasToBeSwitchedOffEP9CPathNode:near
extern unk_858c48:byte
public _ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib
public loc_45284c
public loc_45285a
public loc_452880
public loc_45294e
public loc_452959
public loc_452977
public loc_452994
public loc_4529a0
public loc_4529bd
public loc_4529c3
public loc_4529c5
public loc_4529da
.text segment byte public use32 'CODE'
_ZN9CPathFind32SwitchRoadsOffInAreaForOneRegionEffffffbbib:
mov edx, dword ptr [esp + 024h]
sub esp, 020h
push edi
mov edi, ecx
mov eax, dword ptr [edi + edx*4 + 0804h]
test eax, eax
je near ptr loc_4529da
mov al, byte ptr [esp + 044h]
test al, al
je short loc_45284c
mov eax, dword ptr [edi + edx*4 + 010C4h]
xor ecx, ecx
jmp short loc_45285a
loc_45284c:
mov ecx, dword ptr [edi + edx*4 + 010C4h]
mov eax, dword ptr [edi + edx*4 + 0FA4h]
loc_45285a:
cmp ecx, eax
jge near ptr loc_4529da
push ebx
mov ebx, dword ptr [esp + 044h]
push ebp
mov ebp, ecx
imul ebp, ebp, 01Ch
sub eax, ecx
push esi
mov dword ptr [esp + 010h], eax
jmp short loc_452880
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_452880:
mov esi, dword ptr [edi + edx*4 + 0804h]
movsx eax, word ptr [esi + ebp*1 + 8]
add esi, ebp
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne near ptr loc_4529c3
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jp near ptr loc_4529c5
movsx ecx, word ptr [esi + 0Ah]
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 03Ch]
fnstsw ax
test ah, 1
jne near ptr loc_4529c3
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jp near ptr loc_4529c5
lea edx, [esp + 018h]
push edx
mov ecx, esi
call near ptr CPathNode__GetCoors
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 1
jne near ptr loc_4529bd
lea eax, [esp + 024h]
push eax
mov ecx, esi
call near ptr CPathNode__GetCoors
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 041h
jp near ptr loc_4529bd
push esi
mov ecx, edi
call near ptr _ZN9CPathFind26ThisNodeHasToBeSwitchedOffEP9CPathNode
test al, al
je near ptr loc_4529bd
mov eax, dword ptr [esp + 058h]
test al, al
je short loc_45294e
mov cl, byte ptr [esi + 018h]
mov dl, byte ptr [esi + 019h]
shr cl, 5
xor cl, dl
test cl, 1
jmp short loc_452959
loc_45294e:
mov dl, byte ptr [esi + 018h]
shr dl, 5
and dl, 1
db 03Ah,0D3h ; cmp dl, bl
loc_452959:
je short loc_4529bd
push eax
push ebx
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 05Ch]
push ecx
push esi
mov ecx, edi
call near ptr _ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb
mov eax, dword ptr [esp + 050h]
test eax, eax
je short loc_452994
loc_452977:
mov edx, dword ptr [esp + 058h]
push edx
push ebx
push 0
lea ecx, [esp + 05Ch]
push ecx
push eax
mov ecx, edi
call near ptr _ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb
mov eax, dword ptr [esp + 050h]
test eax, eax
jne short loc_452977
loc_452994:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je short loc_4529bd
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4529a0:
mov edx, dword ptr [esp + 058h]
push edx
push ebx
push 0
lea ecx, [esp + 058h]
push ecx
push eax
mov ecx, edi
call near ptr _ZN9CPathFind26SwitchOffNodeAndNeighboursEP9CPathNodePS1_S2_bb
mov eax, dword ptr [esp + 04Ch]
test eax, eax
jne short loc_4529a0
loc_4529bd:
mov edx, dword ptr [esp + 054h]
jmp short loc_4529c5
loc_4529c3:
fstp st(0)
loc_4529c5:
mov eax, dword ptr [esp + 010h]
add ebp, 01Ch
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_452880
pop esi
pop ebp
pop ebx
loc_4529da:
pop edi
add esp, 020h
ret 028h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
