.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _rand:near
extern fMinusOne:byte
extern unk_858cb0:byte
extern unk_8d2f00:byte
extern unk_8d2f04:byte
extern unk_8d2f08:byte
extern unk_8d2f0c:byte
public sub_6796c0
public loc_679715
public loc_679747
public loc_67975d
public loc_679779
public loc_6797ba
public loc_6797fb
public loc_679811
public loc_67984f
public loc_679852
public loc_67992d
public loc_679930
public loc_679974
public loc_67997e
public loc_67998b
public loc_67999e
public loc_6799e7
public loc_679a8c
.text segment byte public use32 'CODE'
sub_6796c0:
sub esp, 094h
push ebx
mov ebx, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ebx + 046Ch]
push ebp
mov eax, 0100h
db 085h,0C8h ; test eax, ecx
push esi
push edi
db 0Fh,085h,09Ah,02h,00h,00h ; jne 0x67997e
test dword ptr [ebx + 040h], eax
db 0Fh,085h,091h,02h,00h,00h ; jne 0x67997e
mov ebp, dword ptr [ebx + 014h]
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 1
mov dword ptr [esp + 060h], 2
mov dword ptr [esp + 064h], 3
mov edi, 8
loc_679715:
call near ptr _rand
mov esi, eax
and esi, 3
call near ptr _rand
mov edx, dword ptr [esp + esi*4 + 058h]
and eax, 3
dec edi
lea ecx, [esp + esi*4 + 058h]
mov esi, dword ptr [esp + eax*4 + 058h]
lea eax, [esp + eax*4 + 058h]
mov dword ptr [ecx], esi
mov dword ptr [eax], edx
jne short loc_679715
mov edi, dword ptr [esp + 0ACh]
xor esi, esi
loc_679747:
mov eax, dword ptr [esp + esi*4 + 058h]
cmp eax, 3
mov dword ptr [edi], eax
db 0Fh,087h,0BBh,00h,00h,00h ; ja 0x679811
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x679a8c]
dd offset loc_679a8c
loc_67975d:
lea eax, [ebp + 010h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
jmp near ptr loc_679811
loc_679779:
fld dword ptr [ebp]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
fld dword ptr [ebp + 4]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 050h]
fld dword ptr [ebp + 8]
mov edx, dword ptr [esp + 050h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 014h], edx
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 018h], eax
jmp short loc_679811
loc_6797ba:
fld dword ptr [ebp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ebp + 014h]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 018h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 014h], edx
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
jmp short loc_679811
loc_6797fb:
mov ecx, ebp
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
loc_679811:
fld dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
fmul dword ptr ds:[unk_8d2f00]
mov edx, dword ptr ds:[unk_8d2f08]
mov dword ptr [esp + 0A0h], edx
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d2f00]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2f00]
je short loc_67984f
add eax, 030h
jmp short loc_679852
loc_67984f:
lea eax, [ebx + 4]
loc_679852:
fld dword ptr [eax]
push 0
fld dword ptr [eax + 4]
push 0
fld dword ptr [esp + 0A8h]
push 0
fadd dword ptr [eax + 8]
push 1
push 0
push 1
fstp dword ptr [esp + 094h]
fxch st(1)
push 1
fadd dword ptr [esp + 0A8h]
lea edx, [esp + 050h]
push edx
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 054h], eax
fadd st(0), st(2)
lea eax, [esp + 048h]
push eax
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 0A0h]
mov ecx, dword ptr [esp + 050h]
fadd st(0), st(1)
mov dword ptr [esp + 05Ch], ecx
fstp dword ptr [esp + 054h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 054h]
fsub dword ptr ds:[unk_8d2f04]
fstp dword ptr [esp + 060h]
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_679974
fld dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
fmul dword ptr ds:[unk_858cb0]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cb0]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 048h]
fxch st(1)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 080h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 088h]
fld dword ptr ds:[unk_8d2f08]
je short loc_67992d
add eax, 030h
jmp short loc_679930
loc_67992d:
lea eax, [ebx + 4]
loc_679930:
fadd dword ptr [eax + 8]
mov ecx, dword ptr [eax]
fld dword ptr [eax + 4]
push 0
push 0
fstp dword ptr [esp + 074h]
push 0
push 1
fstp dword ptr [esp + 080h]
push 0
push 1
push 1
lea edx, [esp + 084h]
push edx
lea eax, [esp + 0A0h]
push eax
mov dword ptr [esp + 08Ch], ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_67998b
loc_679974:
inc esi
cmp esi, 2
db 0Fh,08Ch,0C9h,0FDh,0FFh,0FFh ; jl 0x679747
loc_67997e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 094h
ret
loc_67998b:
mov ecx, dword ptr [ebx + 014h]
fld dword ptr ds:[unk_8d2f0c]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_67999e
lea eax, [ebx + 4]
loc_67999e:
test ecx, ecx
fsubr dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov eax, dword ptr ds:[unk_8d2f0c]
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 048h], eax
fstp dword ptr [esp + 03Ch]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 010h]
lea eax, [ecx + 030h]
fmul dword ptr ds:[unk_8d2f00]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d2f00]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8d2f00]
fstp dword ptr [esp + 07Ch]
jne short loc_6799e7
lea eax, [ebx + 4]
loc_6799e7:
fld dword ptr [eax]
push 0
fld dword ptr [eax + 4]
push 0
fld dword ptr [eax + 8]
push 0
fsub dword ptr [esp + 054h]
push 1
push 0
push 1
fstp dword ptr [esp + 060h]
fxch st(1)
push 1
fadd st(0), st(3)
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 054h]
fstp dword ptr [esp + 03Ch]
push edx
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 0A0h]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858cb0]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858cb0]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 06Ch]
fxch st(1)
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fadd st(0), st(2)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 06Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 048h]
fstp st(0)
fstp st(0)
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
mov ecx, dword ptr [esp + 0D4h]
add esp, 024h
neg al
pop edi
sbb al, al
pop esi
inc al
pop ebp
mov byte ptr [ecx], al
mov al, 1
pop ebx
add esp, 094h
ret
loc_679a8c:
dd offset loc_67975d
dd offset loc_679779
dd offset loc_6797ba
dd offset loc_6797fb
nop
nop
nop
nop
.text ends
end
