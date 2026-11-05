.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern fZero:byte
extern sub_426bc0:near
extern unk_858c20:byte
extern unk_859000:byte
public sub_42d950
public loc_42d970
public loc_42d9a0
public loc_42d9bb
public loc_42d9d6
public loc_42d9f2
public loc_42da0e
public loc_42da1b
public loc_42da37
public loc_42da3a
public loc_42da44
public loc_42da4e
public loc_42da57
public loc_42da5a
public loc_42da64
public loc_42da6a
public loc_42daa2
public loc_42daad
.text segment byte public use32 'CODE'
sub_42d950:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_42daad
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
jmp short loc_42d970
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_42d970:
mov esi, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_42daa2
test byte ptr [esi + 01Ch], 1
je near ptr loc_42daa2
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov word ptr [esi + 02Ch], ax
lea eax, [ecx + 030h]
jne short loc_42d9a0
lea eax, [esi + 4]
loc_42d9a0:
fld dword ptr [eax]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_42daa2
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d9bb
lea eax, [esi + 4]
loc_42d9bb:
fld dword ptr [eax]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_42daa2
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d9d6
lea eax, [esi + 4]
loc_42d9d6:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne near ptr loc_42daa2
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d9f2
lea eax, [esi + 4]
loc_42d9f2:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_42daa2
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_42da0e
lea edi, [esi + 4]
loc_42da0e:
mov edx, dword ptr [ebp + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_42da1b
lea eax, [ebp + 4]
loc_42da1b:
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42da4e
test ecx, ecx
je short loc_42da37
add ecx, 030h
jmp short loc_42da3a
loc_42da37:
lea ecx, [esi + 4]
loc_42da3a:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42da44
lea eax, [ebp + 4]
loc_42da44:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fchs
jmp short loc_42da6a
loc_42da4e:
test ecx, ecx
je short loc_42da57
add ecx, 030h
jmp short loc_42da5a
loc_42da57:
lea ecx, [esi + 4]
loc_42da5a:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42da64
lea eax, [ebp + 4]
loc_42da64:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
loc_42da6a:
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jp short loc_42daa2
mov ecx, esi
call near ptr CPlaceable__GetMatrix
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_42daa2
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
push ecx
push edx
push ebp
push esi
call near ptr sub_426bc0
add esp, 010h
loc_42daa2:
test ebx, ebx
jne near ptr loc_42d970
pop edi
pop esi
pop ebp
loc_42daad:
pop ebx
ret
db 090h
.text ends
end
