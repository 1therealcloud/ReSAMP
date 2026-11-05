.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_563500
public loc_563530
public loc_563551
public loc_563554
public loc_563576
public loc_563588
public loc_5635aa
public loc_5635ad
public loc_5635b9
.text segment byte public use32 'CODE'
sub_563500:
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
fmul dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
test edx, edx
fstp dword ptr [esp + 0Ch]
je near ptr loc_5635b9
push ebx
mov bl, byte ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 024h]
mov edi, edi
loc_563530:
mov ecx, dword ptr [edx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ecx + 02Ch], ax
mov edx, dword ptr [edx + 4]
je short loc_5635ad
mov word ptr [ecx + 02Ch], ax
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_563551
add eax, 030h
jmp short loc_563554
loc_563551:
lea eax, [ecx + 4]
loc_563554:
test bl, bl
fld dword ptr [esi]
fsub dword ptr [eax]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
je short loc_563576
fstp st(0)
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
jmp short loc_563588
loc_563576:
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fstp st(0)
loc_563588:
fstp st(0)
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_5635ad
mov ax, word ptr [edi]
cmp ax, word ptr [esp + 028h]
jge short loc_5635ad
test ebp, ebp
je short loc_5635aa
movsx eax, ax
mov dword ptr [ebp + eax*4], ecx
loc_5635aa:
inc word ptr [edi]
loc_5635ad:
test edx, edx
jne near ptr loc_563530
pop edi
pop esi
pop ebp
pop ebx
loc_5635b9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
