.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern fZero:byte
extern sub_4a4a10:near
extern unk_858b88:byte
extern unk_858bf4:byte
extern unk_858cdc:byte
extern unk_859a3c:byte
public sub_4a21d0
public loc_4a2210
public loc_4a22c7
public loc_4a2306
public loc_4a231c
public loc_4a2328
public loc_4a234a
public loc_4a2374
public loc_4a23bc
public loc_4a23ed
public loc_4a2435
public loc_4a2483
public loc_4a24b4
public loc_4a24c4
.text segment byte public use32 'CODE'
sub_4a21d0:
sub esp, 02Ch
push esi
mov esi, dword ptr [esp + 038h]
mov edx, dword ptr [esi + 028h]
movzx eax, word ptr [edx + 060h]
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr [esp + 034h]
fst dword ptr [esp + 034h]
fadd dword ptr [esi + 0Ch]
fcom dword ptr [esi + 8]
fst dword ptr [esi + 0Ch]
fnstsw ax
test ah, 1
jne short loc_4a2210
fstp st(0)
mov al, 1
pop esi
add esp, 02Ch
ret 8
loc_4a2210:
fld dword ptr [esp + 034h]
push ebx
fmul dword ptr [esi + 01Ch]
push ebp
push edi
lea edi, [esi + 01Ch]
fadd dword ptr [esi + 010h]
lea ebx, [esi + 010h]
mov eax, ebx
fstp dword ptr [ebx]
fld dword ptr [esp + 040h]
fmul dword ptr [esi + 020h]
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
fld dword ptr [esp + 040h]
fmul dword ptr [esi + 024h]
fadd dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
mov ebp, dword ptr [eax]
mov dword ptr [esp + 010h], ebp
fdiv dword ptr [esi + 8]
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], ebp
mov eax, edi
mov ebp, dword ptr [eax]
mov dword ptr [esp + 01Ch], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 020h], ebp
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [edx + 8]
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [edx + 054h]
push 0
push eax
mov eax, dword ptr [esp + 04Ch]
push eax
push ecx
add ecx, 02Ch
fstp dword ptr [esp]
push edx
call near ptr sub_4a4a10
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov eax, ebx
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [edi], edx
mov dword ptr [edi + 4], eax
mov eax, dword ptr [esp + 038h]
test al, al
mov dword ptr [edi + 8], ecx
jne short loc_4a22c7
test ah, ah
je short loc_4a2328
loc_4a22c7:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 014h]
push 0
push 1
lea edx, [esp + 04Ch]
push edx
mov edx, dword ptr [ebx]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
mov edx, dword ptr [esp + 050h]
add esp, 018h
test dl, dl
mov cl, al
je short loc_4a2306
test cl, cl
je short loc_4a2306
fld dword ptr [esi + 018h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp short loc_4a2306
mov eax, dword ptr [esp + 044h]
mov dword ptr [esi + 018h], eax
loc_4a2306:
test dh, dh
je short loc_4a2328
test cl, cl
je short loc_4a231c
fld dword ptr [esi + 018h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_4a2328
loc_4a231c:
pop edi
pop ebp
pop ebx
mov al, 1
pop esi
add esp, 02Ch
ret 8
loc_4a2328:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4a234a
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4a2374
loc_4a234a:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_4a2435
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_4a2435
loc_4a2374:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4a23ed
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4a23ed
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4a23bc
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4a24c4
loc_4a23bc:
movzx ecx, byte ptr [esi + 032h]
movzx edx, byte ptr [esi + 031h]
mov dword ptr [esp + 044h], ecx
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
fmul dword ptr ds:[unk_859a3c]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 030h]
fmulp st(1), st(0)
fadd dword ptr [esp + 030h]
fimul dword ptr [esp + 044h]
jmp near ptr loc_4a24b4
loc_4a23ed:
movzx eax, byte ptr [esi + 032h]
movzx ecx, byte ptr [esi + 031h]
mov dword ptr [esp + 044h], eax
pop edi
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], ecx
pop ebp
pop ebx
fmul dword ptr ds:[unk_859a3c]
xor al, al
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 01Ch]
fimul dword ptr [esp + 038h]
fmul dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
pop esi
add esp, 02Ch
ret 8
loc_4a2435:
mov al, byte ptr [esi + 032h]
cmp al, 080h
jae short loc_4a2483
movzx edx, al
movzx eax, byte ptr [esi + 031h]
mov dword ptr [esp + 044h], edx
pop edi
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], eax
pop ebp
pop ebx
fmul dword ptr ds:[unk_858b88]
xor al, al
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fadd dword ptr [esp + 01Ch]
fimul dword ptr [esp + 038h]
fmul dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
pop esi
add esp, 02Ch
ret 8
loc_4a2483:
movzx edx, byte ptr [esi + 031h]
movzx ecx, al
mov dword ptr [esp + 044h], ecx
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
fsub dword ptr ds:[unk_858bf4]
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 030h]
fmulp st(1), st(0)
fadd dword ptr [esp + 030h]
fimul dword ptr [esp + 044h]
loc_4a24b4:
fmul dword ptr [esp + 040h]
fmul dword ptr ds:[unk_859a3c]
fsubr dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
loc_4a24c4:
pop edi
pop ebp
pop ebx
xor al, al
pop esi
add esp, 02Ch
ret 8
.text ends
end
