.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859a3c:byte
extern unk_859d5c:byte
public _ImageResampleGetSpan
public loc_80caea
public loc_80cb97
public loc_80cc24
public loc_80ccd4
.text segment byte public use32 'CODE'
_ImageResampleGetSpan:
sub esp, 010h
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 020h]
push edi
mov eax, edx
mov edi, dword ptr [esi + 010h]
sub eax, ebp
sar ecx, 010h
imul edi, ecx
mov dword ptr [esp + 028h], eax
mov eax, ebp
fild dword ptr [esp + 028h]
sar eax, 010h
lea ecx, [edi + eax*4]
mov edi, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_859d5c]
add ecx, edi
mov edi, edx
sar edi, 010h
cmp eax, edi
fst dword ptr [esp + 024h]
jne short loc_80caea
xor edx, edx
mov eax, dword ptr [esp + 030h]
mov dl, byte ptr [ecx]
mov dword ptr [esp + 028h], edx
xor edx, edx
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax]
mov dl, byte ptr [ecx + 1]
mov dword ptr [esp + 030h], edx
xor edx, edx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax + 4]
mov dl, byte ptr [ecx + 2]
mov dword ptr [esp + 030h], edx
xor edx, edx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax + 8]
mov dl, byte ptr [ecx + 3]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax + 0Ch]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fstp st(0)
jmp near ptr loc_80ccd4
loc_80caea:
xor eax, eax
push ebx
mov al, byte ptr [ecx]
xor ebx, ebx
fstp st(0)
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 034h]
fild dword ptr [esp + 02Ch]
mov esi, ebp
add ecx, 4
and esi, 0FFFF0000h
fmul dword ptr ds:[unk_859a3c]
add esi, 010000h
fstp dword ptr [eax]
mov bl, byte ptr [ecx - 3]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax + 4]
mov bl, byte ptr [ecx - 2]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [eax + 8]
mov bl, byte ptr [ecx - 1]
mov dword ptr [esp + 034h], ebx
mov ebx, esi
fild dword ptr [esp + 034h]
sub ebx, ebp
mov dword ptr [esp + 034h], ebx
mov ebx, esi
fmul dword ptr ds:[unk_859a3c]
sar ebx, 010h
cmp ebx, edi
fstp dword ptr [eax + 0Ch]
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859d5c]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fstp st(0)
je near ptr loc_80cc24
loc_80cb97:
xor ebx, ebx
add esi, 010000h
mov bl, byte ptr [ecx]
add ecx, 4
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
fild dword ptr [esp + 034h]
mov bl, byte ptr [ecx - 3]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
mov bl, byte ptr [ecx - 2]
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
mov bl, byte ptr [ecx - 1]
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], ebx
mov ebx, esi
sar ebx, 010h
fmul dword ptr ds:[unk_859a3c]
cmp ebx, edi
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fadd st(0), st(1)
fstp dword ptr [eax + 4]
fstp st(0)
fld dword ptr [eax + 8]
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [eax + 0Ch]
jne near ptr loc_80cb97
loc_80cc24:
xor ebx, ebx
mov bl, byte ptr [ecx]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
fild dword ptr [esp + 034h]
mov bl, byte ptr [ecx + 1]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 2]
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 3]
sub edx, esi
fmul dword ptr ds:[unk_859a3c]
fild dword ptr [esp + 034h]
mov dword ptr [esp + 034h], ebx
pop ebx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859d5c]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 0Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fadd st(0), st(2)
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fadd st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
fld dword ptr [eax + 0Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [eax + 0Ch]
loc_80ccd4:
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fstp st(0)
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
