.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_5F3650:near
extern fZero:byte
extern g_blendDistInv_:byte
extern sub_5f3660:near
extern sub_5f3ac0:near
extern sub_5f3bc0:near
extern sub_5f6110:near
public sub_6544f0
public loc_65450d
public loc_654510
public loc_654531
public loc_654534
public loc_654569
public loc_65456c
public loc_654592
public loc_65459a
public loc_6545b0
public loc_65466c
public loc_65466f
public loc_654674
public loc_654677
public loc_6546cf
public loc_6546d0
.text segment byte public use32 'CODE'
sub_6544f0:
sub esp, 084h
push ebx
mov ebx, dword ptr [esp + 08Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push edi
mov edi, ecx
je short loc_65450d
add eax, 030h
jmp short loc_654510
loc_65450d:
lea eax, [ebx + 4]
loc_654510:
mov edx, dword ptr [edi + 01Ch]
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 05Ch]
push ecx
push edx
push eax
call near ptr dummy_5F3650
mov eax, dword ptr [ebx + 014h]
add esp, 0Ch
test eax, eax
je short loc_654531
add eax, 030h
jmp short loc_654534
loc_654531:
lea eax, [ebx + 4]
loc_654534:
lea ecx, [esp + 01Ch]
push ecx
mov ecx, dword ptr [edi + 01Ch]
lea edx, [esp + 030h]
push edx
mov edx, dword ptr [eax + 8]
push ecx
push edx
call near ptr sub_5f3660
mov eax, dword ptr [edi + 01Ch]
push eax
push ebx
call near ptr sub_5f3bc0
add esp, 018h
cmp eax, -1
je short loc_654592
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
je short loc_654569
add ecx, 030h
jmp short loc_65456c
loc_654569:
lea ecx, [ebx + 4]
loc_65456c:
lea edx, [eax + eax*2]
fld dword ptr [esp + edx*4 + 034h]
lea edx, [esp + edx*4 + 02Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + eax*4 + 01Ch]
fstp dword ptr [esp + 8]
jmp short loc_65459a
loc_654592:
mov dword ptr [esp + 8], 0
loc_65459a:
test byte ptr [edi + 0Dh], 1
je near ptr loc_6546d0
push esi
xor edx, edx
lea esi, [edi + 010h]
lea ecx, [esp + 034h]
mov edi, edi
loc_6545b0:
fld dword ptr [ecx - 4]
fmul dword ptr [esi]
fld dword ptr [ecx + 4]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [esi + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 020h]
fst dword ptr [esp + edx*4 + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je near ptr loc_654677
fld dword ptr [ecx + 0Ch]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 8]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 024h]
fst dword ptr [esp + edx*4 + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_65466c
fld dword ptr [ecx + 018h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 014h]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [ecx + 01Ch]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 028h]
fst dword ptr [esp + edx*4 + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_65466f
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 020h]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [ecx + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fadd dword ptr [esp + edx*4 + 02Ch]
fst dword ptr [esp + edx*4 + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_654674
add edx, 4
add ecx, 030h
cmp edx, 4
jl near ptr loc_6545b0
jmp short loc_654677
loc_65466c:
inc edx
jmp short loc_654677
loc_65466f:
add edx, 2
jmp short loc_654677
loc_654674:
add edx, 3
loc_654677:
cmp edx, 4
jne short loc_6546cf
mov ecx, dword ptr [edi + 01Ch]
push ecx
push esi
call near ptr sub_5f3ac0
add esp, 8
cmp eax, -1
je short loc_6546cf
fld dword ptr [esp + eax*4 + 010h]
lea eax, [eax + eax*2]
fchs
lea eax, [esp + eax*4 + 030h]
fadd dword ptr ds:[g_blendDistInv_]
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esp + 014h]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 018h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
loc_6546cf:
pop esi
loc_6546d0:
mov dl, byte ptr [edi + 0Eh]
mov ecx, dword ptr [edi + 020h]
shl dl, 4
movsx eax, dl
sar eax, 4
push eax
mov eax, dword ptr [edi + 01Ch]
push ecx
lea edx, [edi + 010h]
push edx
push eax
push ebx
call near ptr sub_5f6110
mov bl, byte ptr [edi + 0Dh]
fld dword ptr [esp + 01Ch]
shl al, 2
xor al, bl
add esp, 014h
mov cl, bl
and al, 03Ch
xor cl, al
mov byte ptr [edi + 0Dh], cl
pop edi
pop ebx
add esp, 084h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
