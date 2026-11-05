.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__OperatorMinus:near
extern EmptyNodeAddress:byte
extern ThePaths:byte
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern fOne:byte
extern g_interiorMan:byte
extern sub_44d230:near
extern sub_452760:near
extern sub_598240:near
extern sub_5983d0:near
extern sub_598620:near
extern sub_667310:near
extern sub_667900:near
extern sub_66ef20:near
extern unk_858b3c:byte
extern unk_858b40:byte
extern unk_96f854:byte
public sub_66efa0
public loc_66eff1
public loc_66eff3
public loc_66f013
public loc_66f016
public loc_66f035
public loc_66f038
public loc_66f055
public loc_66f062
public loc_66f0f8
public loc_66f0fb
public loc_66f147
public loc_66f1c1
public loc_66f210
public loc_66f232
public loc_66f267
public loc_66f2aa
public loc_66f2bd
public loc_66f379
public loc_66f37c
public loc_66f394
public loc_66f3cc
public loc_66f3cf
public loc_66f3ed
public loc_66f410
public loc_66f41f
public loc_66f429
public loc_66f42c
public loc_66f43b
.text segment byte public use32 'CODE'
sub_66efa0:
sub esp, 020h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 02Ch]
push edi
mov dword ptr [eax], 0
fld dword ptr [esi + 014h]
fadd dword ptr ds:[fOne]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 0Ch]
push 0
lea ecx, [esp + 017h]
push ecx
push ecx
fstp dword ptr [esp]
lea ebp, [esi + 0Ch]
push edx
push eax
mov byte ptr [esp + 027h], 0
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 027h]
add esp, 014h
test al, al
je short loc_66eff1
fadd dword ptr ds:[fOne]
fstp dword ptr [esi + 014h]
jmp short loc_66eff3
loc_66eff1:
fstp st(0)
loc_66eff3:
mov ebx, dword ptr [esp + 034h]
mov ecx, dword ptr [ebx + 047Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov edx, dword ptr [ecx + 0CCh]
mov dword ptr [esp + 034h], edx
je short loc_66f013
add eax, 030h
jmp short loc_66f016
loc_66f013:
lea eax, [ebx + 4]
loc_66f016:
mov ecx, dword ptr [esp + 034h]
push ecx
push ebp
push eax
push ebx
mov ecx, esi
call near ptr sub_66ef20
test al, al
jne short loc_66f055
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_66f035
add eax, 030h
jmp short loc_66f038
loc_66f035:
lea eax, [ebx + 4]
loc_66f038:
mov edx, dword ptr [esi + 02Ch]
push edx
lea edi, [esi + 028h]
push edi
push ebp
push eax
push 1
mov ecx, offset ThePaths
call near ptr sub_452760
mov eax, dword ptr ds:[EmptyNodeAddress]
mov dword ptr [edi], eax
loc_66f055:
mov edi, dword ptr [ebx + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_66f062
lea eax, [ebx + 4]
loc_66f062:
fld dword ptr [eax + 8]
fsub dword ptr [esi + 014h]
fabs
fcomp dword ptr [esi + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_66f147
mov eax, dword ptr [esi + 02Ch]
cmp dword ptr [eax], 0
jle near ptr loc_66f147
test byte ptr [esi + 04Ch], 1
jne near ptr loc_66f147
db 066h,081h,078h,04h,0FFh,0FFh ; cmp word ptr [eax + 4], 0xffff
je near ptr loc_66f210
mov eax, dword ptr [eax + 4]
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_66f210
mov dword ptr [esp + 034h], eax
mov ecx, dword ptr [esp + 034h]
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, ax
lea edx, [esp + 024h]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr sub_667310
test edi, edi
fld dword ptr [ebp]
mov dword ptr [esp + 020h], 0
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
je short loc_66f0f8
add edi, 030h
jmp short loc_66f0fb
loc_66f0f8:
lea edi, [ebx + 4]
loc_66f0fb:
push edi
push ebp
lea ecx, [esp + 02Ch]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 018h]
mov dword ptr [esp + 02Ch], 0
call near ptr CVector__Magnitude
fstp dword ptr [esp + 034h]
lea ecx, [esp + 024h]
call near ptr CVector__Magnitude
fadd dword ptr ds:[unk_858b3c]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp near ptr loc_66f210
mov eax, dword ptr [esi + 02Ch]
mov dword ptr [eax], 0
jmp near ptr loc_66f210
loc_66f147:
mov ebp, dword ptr [esi + 02Ch]
cmp dword ptr [ebp], 0
jle near ptr loc_66f210
test byte ptr [esi + 04Ch], 1
jne near ptr loc_66f210
db 066h,081h,07Dh,04h,0FFh,0FFh ; cmp word ptr [ebp + 4], 0xffff
je near ptr loc_66f210
mov eax, dword ptr [ebp + 4]
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_66f210
mov dword ptr [esp + 034h], eax
mov ecx, dword ptr [esp + 034h]
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, ax
lea edx, [esp + 024h]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr sub_667310
test edi, edi
fld dword ptr [esi + 0Ch]
lea eax, [edi + 030h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 010h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
jne short loc_66f1c1
lea eax, [ebx + 4]
loc_66f1c1:
fld dword ptr [esi + 0Ch]
fsub dword ptr [eax]
fld dword ptr [esi + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fld st(2)
fmulp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fsqrt
fxch st(2)
fxch st(2)
fadd dword ptr ds:[unk_858b40]
fxch st(2)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_66f210
mov dword ptr [ebp], 0
loc_66f210:
push ebx
mov ecx, offset g_interiorMan
call near ptr sub_598240
test eax, eax
jne near ptr loc_66f2bd
mov ecx, dword ptr [esi + 02Ch]
mov eax, dword ptr [ecx]
xor edi, edi
test eax, eax
jle near ptr loc_66f3ed
loc_66f232:
mov edx, dword ptr [esi + 02Ch]
mov eax, dword ptr [edx + edi*4 + 4]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov dword ptr [esp + 034h], eax
je short loc_66f267
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
test eax, eax
je short loc_66f267
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 038h]
shr ecx, 010h
imul ecx, ecx, 01Ch
add ecx, eax
call near ptr sub_667310
loc_66f267:
fld dword ptr [esp + 020h]
mov edx, dword ptr [ebx + 047Ch]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [edx + 0CCh]
mov ecx, eax
push ecx
mov dword ptr [esp + 018h], eax
lea eax, [esi + 0Ch]
push eax
lea edx, [esp + 020h]
push edx
push ebx
mov ecx, esi
call near ptr sub_66ef20
inc edi
test al, al
jne short loc_66f2aa
mov eax, dword ptr [esi + 02Ch]
cmp edi, dword ptr [eax]
jl short loc_66f232
jmp near ptr loc_66f3ed
loc_66f2aa:
cmp edi, 8
jg near ptr loc_66f3ed
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [ecx], edi
jmp near ptr loc_66f3ed
loc_66f2bd:
mov edi, dword ptr [esi + 02Ch]
cmp dword ptr [edi], 0
je near ptr loc_66f3ed
db 066h,081h,07Fh,04h,0FFh,0FFh ; cmp word ptr [edi + 4], 0xffff
je near ptr loc_66f3ed
movzx edx, word ptr [edi + 4]
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
je near ptr loc_66f3ed
push ebx
mov ecx, offset g_interiorMan
call near ptr sub_598620
mov ebp, eax
mov eax, dword ptr [edi + 4]
lea ecx, [esp + 018h]
push ecx
mov ecx, eax
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx edx, ax
mov dword ptr [esp + 038h], eax
add ecx, dword ptr [edx*4 + unk_96f854]
call near ptr sub_667310
lea eax, [esp + 018h]
fld dword ptr [esp + 020h]
push eax
fadd dword ptr ds:[fOne]
mov ecx, offset g_interiorMan
fstp dword ptr [esp + 024h]
call near ptr sub_5983d0
test ebp, ebp
je short loc_66f394
cmp ebp, eax
je near ptr loc_66f3ed
mov ecx, dword ptr [ebp + 03F0h]
mov edx, dword ptr [edi + 4]
add ebp, 03F0h
push ecx
push edx
mov ecx, offset ThePaths
call near ptr sub_44d230
test al, al
jne near ptr loc_66f3ed
mov eax, dword ptr [esi + 02Ch]
mov dword ptr [eax], 0
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_66f379
lea ebx, [eax + 030h]
jmp short loc_66f37c
loc_66f379:
add ebx, 4
loc_66f37c:
mov ecx, dword ptr [esi + 02Ch]
push ecx
push ebp
lea eax, [esi + 0Ch]
push eax
push ebx
push 1
mov ecx, offset ThePaths
call near ptr sub_452760
jmp short loc_66f3ed
loc_66f394:
test eax, eax
je short loc_66f3ed
mov edx, dword ptr [eax + 03F0h]
lea ebp, [eax + 03F0h]
mov eax, dword ptr [edi + 4]
push edx
push eax
mov ecx, offset ThePaths
call near ptr sub_44d230
test al, al
jne short loc_66f3ed
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [ecx], 0
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_66f3cc
lea ebx, [eax + 030h]
jmp short loc_66f3cf
loc_66f3cc:
add ebx, 4
loc_66f3cf:
mov edx, dword ptr [esi + 02Ch]
push edx
push ebp
push ebx
lea eax, [esi + 0Ch]
push eax
push 1
mov ecx, offset ThePaths
call near ptr sub_452760
mov ecx, dword ptr [esi + 02Ch]
call near ptr sub_667900
loc_66f3ed:
mov edi, dword ptr [esi + 02Ch]
xor ecx, ecx
db 066h,081h,07Eh,034h,0FFh,0FFh ; cmp word ptr [esi + 0x34], 0xffff
mov dword ptr [esi + 038h], ecx
mov edx, dword ptr [edi]
je short loc_66f429
cmp edx, ecx
jle short loc_66f42c
mov bx, word ptr [esi + 034h]
lea eax, [edi + 4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_66f410:
cmp bx, word ptr [eax]
jne short loc_66f41f
mov bp, word ptr [esi + 036h]
cmp bp, word ptr [eax + 2]
je short loc_66f429
loc_66f41f:
inc ecx
add eax, 4
cmp ecx, edx
jl short loc_66f410
jmp short loc_66f42c
loc_66f429:
mov dword ptr [esi + 038h], ecx
loc_66f42c:
cmp dword ptr [edi], 0
jle short loc_66f43b
mov eax, dword ptr [esi + 038h]
mov ecx, dword ptr [edi + eax*4 + 4]
mov dword ptr [esi + 034h], ecx
loc_66f43b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
