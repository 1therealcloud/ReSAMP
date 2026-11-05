.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern fZero:byte
extern sub_426970:near
extern unk_858b90:byte
public sub_42d7e0
public loc_42d800
public loc_42d83a
public loc_42d855
public loc_42d870
public loc_42d88c
public loc_42d8a8
public loc_42d8b5
public loc_42d8d1
public loc_42d8d4
public loc_42d8de
public loc_42d8e8
public loc_42d8f1
public loc_42d8f4
public loc_42d8fe
public loc_42d904
public loc_42d935
public loc_42d940
.text segment byte public use32 'CODE'
sub_42d7e0:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_42d940
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
jmp short loc_42d800
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_42d800:
mov edx, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [edx + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_42d935
test byte ptr [edx + 01Ch], 1
je near ptr loc_42d935
cmp edx, dword ptr [esp + 01Ch]
je near ptr loc_42d935
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
mov word ptr [edx + 02Ch], ax
lea eax, [ecx + 030h]
jne short loc_42d83a
lea eax, [edx + 4]
loc_42d83a:
fld dword ptr [eax]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne near ptr loc_42d935
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d855
lea eax, [edx + 4]
loc_42d855:
fld dword ptr [eax]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_42d935
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d870
lea eax, [edx + 4]
loc_42d870:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne near ptr loc_42d935
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d88c
lea eax, [edx + 4]
loc_42d88c:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp near ptr loc_42d935
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_42d8a8
lea edi, [edx + 4]
loc_42d8a8:
mov esi, dword ptr [ebp + 014h]
test esi, esi
lea eax, [esi + 030h]
jne short loc_42d8b5
lea eax, [ebp + 4]
loc_42d8b5:
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42d8e8
test ecx, ecx
je short loc_42d8d1
add ecx, 030h
jmp short loc_42d8d4
loc_42d8d1:
lea ecx, [edx + 4]
loc_42d8d4:
test esi, esi
lea eax, [esi + 030h]
jne short loc_42d8de
lea eax, [ebp + 4]
loc_42d8de:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fchs
jmp short loc_42d904
loc_42d8e8:
test ecx, ecx
je short loc_42d8f1
add ecx, 030h
jmp short loc_42d8f4
loc_42d8f1:
lea ecx, [edx + 4]
loc_42d8f4:
test esi, esi
lea eax, [esi + 030h]
jne short loc_42d8fe
lea eax, [ebp + 4]
loc_42d8fe:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
loc_42d904:
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp short loc_42d935
cmp dword ptr [edx + 0584h], ebp
je short loc_42d935
cmp dword ptr [edx + 0FCh], ebp
je short loc_42d935
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
push ecx
push eax
push ebp
push edx
call near ptr sub_426970
add esp, 010h
loc_42d935:
test ebx, ebx
jne near ptr loc_42d800
pop edi
pop esi
pop ebp
loc_42d940:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
