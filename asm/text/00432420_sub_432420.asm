.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern fZero:byte
extern sub_412a80:near
extern sub_42d0e0:near
extern unk_85862c:byte
extern unk_858b3c:byte
public sub_432420
public loc_432440
public loc_4324d0
public loc_4324ee
public loc_4324f9
public loc_432500
public loc_432507
public loc_432529
public loc_43255b
public loc_432584
public loc_4325a5
public loc_4325b0
public loc_4325b5
.text segment byte public use32 'CODE'
sub_432420:
mov eax, dword ptr [esp + 4]
sub esp, 018h
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_4325b0
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_432440:
mov ebp, dword ptr [ebx]
cmp ebp, esi
mov ebx, dword ptr [ebx + 4]
je near ptr loc_4325a5
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ebp + 02Ch], ax
je near ptr loc_4325a5
test byte ptr [ebp + 01Ch], 1
je near ptr loc_4325a5
lea ecx, [esp + 010h]
push ecx
mov ecx, ebp
mov word ptr [ebp + 02Ch], ax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne near ptr loc_4325a5
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4325a5
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne near ptr loc_4325a5
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp near ptr loc_4325a5
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_4324d0
lea eax, [esi + 4]
loc_4324d0:
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_4324f9
test ecx, ecx
jne short loc_4324ee
lea eax, [esi + 4]
loc_4324ee:
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fchs
jmp short loc_432507
loc_4324f9:
test ecx, ecx
jne short loc_432500
lea eax, [esi + 4]
loc_432500:
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
loc_432507:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp near ptr loc_4325a5
test ecx, ecx
lea edx, [ecx + 030h]
jne near ptr loc_4325b5
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_432529:
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push edi
mov edi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
push edi
push ecx
push edx
push eax
call near ptr sub_412a80
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esi + 014h]
add esp, 018h
test eax, eax
lea edi, [eax + 030h]
jne short loc_43255b
lea edi, [esi + 4]
loc_43255b:
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 02Ch]
fmul dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fsubr dword ptr [esp + 018h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_432584
fchs
loc_432584:
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_4325a5
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 044h]
push edx
push eax
push esi
push ebp
call near ptr sub_42d0e0
add esp, 010h
loc_4325a5:
test ebx, ebx
jne near ptr loc_432440
pop edi
pop esi
pop ebp
loc_4325b0:
pop ebx
add esp, 018h
ret
loc_4325b5:
lea eax, [ecx + 030h]
jmp near ptr loc_432529
db 090h,090h,090h
.text ends
end
