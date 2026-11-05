.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_5635c0
public loc_5635f0
public loc_563621
public loc_563624
public loc_56364a
public loc_56365c
public loc_56367e
public loc_563681
public loc_56368c
.text segment byte public use32 'CODE'
sub_5635c0:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
fmul dword ptr [esp + 010h]
push esi
mov esi, dword ptr [eax]
test esi, esi
fstp dword ptr [esp + 014h]
je near ptr loc_56368c
mov edx, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 02Ch]
push edi
mov edi, dword ptr [esp + 028h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5635f0:
mov ecx, dword ptr [esi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ecx + 02Ch], ax
mov esi, dword ptr [esi + 4]
je near ptr loc_563681
mov ebx, dword ptr [esp + 014h]
mov word ptr [ecx + 02Ch], ax
movsx eax, word ptr [ecx + 022h]
cmp eax, ebx
jne short loc_563681
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_563621
add eax, 030h
jmp short loc_563624
loc_563621:
lea eax, [ecx + 4]
loc_563624:
fld dword ptr [edx]
fsub dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
mov al, byte ptr [esp + 024h]
test al, al
je short loc_56364a
fstp st(0)
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
jmp short loc_56365c
loc_56364a:
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fstp st(0)
loc_56365c:
fstp st(0)
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_563681
mov ax, word ptr [edi]
cmp ax, word ptr [esp + 02Ch]
jge short loc_563681
test ebp, ebp
je short loc_56367e
movsx eax, ax
mov dword ptr [ebp + eax*4], ecx
loc_56367e:
inc word ptr [edi]
loc_563681:
test esi, esi
jne near ptr loc_5635f0
pop edi
pop ebp
pop ebx
loc_56368c:
pop esi
ret
db 090h,090h
.text ends
end
