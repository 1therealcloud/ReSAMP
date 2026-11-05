.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
public _sub_44FB60
public loc_44fb80
public loc_44fbae
public loc_44fbbd
public loc_44fbc1
public loc_44fbe0
public loc_44fbfa
public loc_44fc0c
public loc_44fca6
public loc_44fcac
public loc_44fcbc
public loc_44fcd1
.text segment byte public use32 'CODE'
_sub_44FB60:
sub esp, 028h
push ebx
push ebp
push esi
xor edx, edx
lea ebp, [ecx + 010C4h]
mov cl, byte ptr [esp + 058h]
push edi
mov dword ptr [esp + 010h], edx
jmp short loc_44fb80
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_44fb80:
mov eax, dword ptr [ebp - 08C0h]
test eax, eax
je near ptr loc_44fcbc
movzx eax, byte ptr [esp + 044h]
sub eax, 0
je short loc_44fbae
dec eax
jne short loc_44fbbd
mov esi, dword ptr [ebp]
mov eax, dword ptr [ebp - 0120h]
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 05Ch], eax
jmp short loc_44fbc1
loc_44fbae:
mov eax, dword ptr [ebp]
xor esi, esi
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 05Ch], eax
jmp short loc_44fbc1
loc_44fbbd:
mov esi, dword ptr [esp + 014h]
loc_44fbc1:
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 05Ch]
cmp esi, eax
fmul dword ptr [esp + 040h]
fstp dword ptr [esp + 01Ch]
jge near ptr loc_44fcbc
mov edi, esi
imul edi, edi, 01Ch
mov edi, edi
loc_44fbe0:
mov eax, dword ptr [ebp - 08C0h]
mov bl, byte ptr [esp + 050h]
add eax, edi
test bl, bl
je short loc_44fbfa
test byte ptr [eax + 018h], 020h
jne near ptr loc_44fcac
loc_44fbfa:
mov bl, byte ptr [esp + 058h]
test bl, bl
je short loc_44fc0c
test byte ptr [eax + 019h], 2
jne near ptr loc_44fcac
loc_44fc0c:
mov bl, byte ptr [eax + 018h]
shr bl, 7
db 03Ah,0CBh ; cmp cl, bl
jne near ptr loc_44fcac
movsx ebx, word ptr [eax + 8]
mov dword ptr [esp + 018h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 018h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 018h], ebx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
fld dword ptr [eax]
fsub st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 4]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [eax + 8]
fsub dword ptr [esp + 034h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fcomp dword ptr [esp + 01Ch]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_44fca6
mov eax, dword ptr [esp + 04Ch]
mov bx, word ptr [esp + 010h]
mov word ptr [eax + edx*4], bx
mov word ptr [eax + edx*4 + 2], si
inc edx
loc_44fca6:
cmp edx, dword ptr [esp + 048h]
je short loc_44fcd1
loc_44fcac:
mov eax, dword ptr [esp + 05Ch]
inc esi
add edi, 01Ch
cmp esi, eax
jl near ptr loc_44fbe0
loc_44fcbc:
mov eax, dword ptr [esp + 010h]
inc eax
add ebp, 4
cmp eax, 048h
mov dword ptr [esp + 010h], eax
jl near ptr loc_44fb80
loc_44fcd1:
pop edi
pop esi
pop ebp
mov eax, edx
pop ebx
add esp, 028h
ret 028h
db 090h,090h,090h
.text ends
end
