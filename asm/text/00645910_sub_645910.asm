.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern sub_5f3660:near
extern sub_5f3ac0:near
extern sub_5f3dd0:near
public sub_645910
public loc_645936
public loc_645938
public loc_64593b
public loc_64595a
public loc_64595d
public loc_645989
public loc_64598c
public loc_6459b3
public loc_6459fb
public loc_645abb
public loc_645ad0
public loc_645af5
public loc_645b01
public loc_645b2b
.text segment byte public use32 'CODE'
sub_645910:
sub esp, 0CCh
push edi
mov edi, ecx
mov eax, dword ptr [edi + 04Ch]
test eax, eax
jne short loc_64593b
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
test eax, eax
je short loc_645936
mov dword ptr [eax], 0
jmp short loc_645938
loc_645936:
xor eax, eax
loc_645938:
mov dword ptr [edi + 04Ch], eax
loc_64593b:
mov eax, dword ptr [edi + 04Ch]
push ebx
mov ebx, dword ptr [esp + 0D8h]
mov dword ptr [eax], 0
mov eax, dword ptr [ebx + 014h]
test eax, eax
push ebp
push esi
je short loc_64595a
add eax, 030h
jmp short loc_64595d
loc_64595a:
lea eax, [ebx + 4]
loc_64595d:
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call near ptr sub_5f3ac0
mov edx, dword ptr [edi + 0Ch]
push edx
lea esi, [edi + 038h]
push esi
mov dword ptr [esp + 020h], eax
call near ptr sub_5f3ac0
mov ebp, eax
mov eax, dword ptr [ebx + 014h]
add esp, 010h
test eax, eax
je short loc_645989
add eax, 030h
jmp short loc_64598c
loc_645989:
lea eax, [ebx + 4]
loc_64598c:
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr [edi + 0Ch]
lea edx, [esp + 04Ch]
push edx
mov edx, dword ptr [eax + 8]
push ecx
push edx
call near ptr sub_5f3660
mov edx, dword ptr [ebx + 014h]
add esp, 010h
test edx, edx
lea ecx, [edx + 030h]
jne short loc_6459b3
lea ecx, [ebx + 4]
loc_6459b3:
test edx, edx
mov eax, dword ptr [esp + 010h]
lea eax, [eax + eax*2]
fld dword ptr [esp + eax*4 + 050h]
lea eax, [esp + eax*4 + 048h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
mov ecx, dword ptr [esp + 010h]
faddp st(1), st(0)
fadd dword ptr [esp + ecx*4 + 038h]
fchs
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 014h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
lea eax, [edx + 030h]
jne short loc_6459fb
lea eax, [ebx + 4]
loc_6459fb:
fld dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 0Ch]
fadd dword ptr [eax]
push 0
lea edx, [esp + 07Ch]
push edx
fstp dword ptr [esp + 034h]
lea edx, [esp + 034h]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 038h]
fadd dword ptr [eax + 8]
lea eax, [ebp + ebp*2]
lea eax, [esp + eax*4 + 050h]
mov dword ptr [esp + 080h], 0
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 8]
fmul dword ptr [eax + 8]
fld dword ptr [esi + 4]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [esp + ebp*4 + 040h]
fchs
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [eax + 8]
lea eax, [esp + 028h]
push eax
push ecx
fstp dword ptr [esp + 02Ch]
push edx
fadd dword ptr [esi]
push ebx
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 040h]
call near ptr sub_5f3dd0
mov eax, dword ptr [edi + 04Ch]
mov ecx, dword ptr [eax]
add esp, 018h
cmp ecx, 8
jge short loc_645abb
lea ecx, [ecx + ecx*2]
lea edx, [eax + ecx*4 + 4]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 8], ecx
inc dword ptr [eax]
loc_645abb:
mov eax, dword ptr [esp + 078h]
xor esi, esi
test eax, eax
jle short loc_645b01
lea edx, [esp + 07Ch]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_645ad0:
mov eax, dword ptr [edi + 04Ch]
mov ecx, dword ptr [eax]
cmp ecx, 8
jge short loc_645af5
lea ecx, [ecx + ecx*2]
lea ecx, [eax + ecx*4 + 4]
mov ebx, edx
mov ebp, dword ptr [ebx]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [ecx + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [ecx + 8], ebx
inc dword ptr [eax]
loc_645af5:
mov eax, dword ptr [esp + 078h]
inc esi
add edx, 0Ch
cmp esi, eax
jl short loc_645ad0
loc_645b01:
mov edi, dword ptr [edi + 04Ch]
mov eax, dword ptr [edi]
cmp eax, 8
pop esi
pop ebp
pop ebx
jge short loc_645b2b
mov ecx, dword ptr [esp + 014h]
lea edx, [eax + eax*2]
lea eax, [edi + edx*4 + 4]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
inc dword ptr [edi]
loc_645b2b:
pop edi
add esp, 0CCh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
