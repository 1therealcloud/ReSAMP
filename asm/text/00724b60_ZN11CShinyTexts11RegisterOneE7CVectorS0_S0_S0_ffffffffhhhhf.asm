.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c7c6f8:byte
extern unk_c7d258:byte
extern unk_c7d264:byte
extern unk_c7d270:byte
extern unk_c7d27c:byte
extern unk_c7d288:byte
extern unk_c7d28c:byte
extern unk_c7d290:byte
extern unk_c7d294:byte
extern unk_c7d298:byte
extern unk_c7d29c:byte
extern unk_c7d2a0:byte
extern unk_c7d2a4:byte
extern unk_c7d2a8:byte
extern unk_c7d2ac:byte
extern unk_c7d2ad:byte
extern unk_c7d2ae:byte
extern unk_c7d2af:byte
public _ZN11CShinyTexts11RegisterOneE7CVectorS0_S0_S0_ffffffffhhhhf
public loc_724b7f
public loc_724b84
public loc_724d26
public loc_724d2f
public loc_724d30
.text segment byte public use32 'CODE'
_ZN11CShinyTexts11RegisterOneE7CVectorS0_S0_S0_ffffffffhhhhf:
push ecx
push edi
mov edi, dword ptr ds:[unk_c7c6f8]
cmp edi, 020h
jge near ptr loc_724d30
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_724b7f
add eax, 030h
jmp short loc_724b84
loc_724b7f:
mov eax, offset unk_b6f02c
loc_724b84:
fld dword ptr [esp + 0Ch]
push esi
fsub dword ptr [eax]
mov esi, edi
fld dword ptr [esp + 014h]
imul esi, esi, 058h
fsub dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esi + unk_c7d2a8]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 041h
jp near ptr loc_724d2f
mov ecx, dword ptr [esp + 010h]
fld dword ptr [esp + 070h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
lea eax, [esi + unk_c7d258]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
lea edx, [esi + unk_c7d264]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
lea ecx, [esi + unk_c7d270]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
lea eax, [esi + unk_c7d27c]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esi + unk_c7d288], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esi + unk_c7d28c], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [esi + unk_c7d290], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esi + unk_c7d294], edx
mov edx, dword ptr [esp + 058h]
mov dword ptr [esi + unk_c7d298], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esi + unk_c7d29c], ecx
mov cl, byte ptr [esp + 060h]
mov dword ptr [esi + unk_c7d2a0], edx
mov dl, byte ptr [esp + 064h]
mov dword ptr [esi + unk_c7d2a4], eax
mov al, byte ptr [esp + 068h]
mov byte ptr [esi + unk_c7d2ac], cl
mov cl, byte ptr [esp + 06Ch]
mov byte ptr [esi + unk_c7d2ad], dl
mov byte ptr [esi + unk_c7d2ae], al
mov byte ptr [esi + unk_c7d2af], cl
fcom dword ptr [esi + unk_c7d2a8]
fnstsw ax
test ah, 5
jp short loc_724d26
fld dword ptr [esi + unk_c7d2a8]
movzx edx, byte ptr [esi + unk_c7d2ad]
fsub st(0), st(1)
mov dword ptr [esp + 8], edx
fdivrp st(1), st(0)
fsubr dword ptr ds:[fOne]
fild dword ptr [esp + 8]
fmul st(0), st(1)
call near ptr __ftol2
mov byte ptr [esi + unk_c7d2ad], al
movzx eax, byte ptr [esi + unk_c7d2ae]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul st(0), st(1)
call near ptr __ftol2
mov byte ptr [esi + unk_c7d2ae], al
movzx ecx, byte ptr [esi + unk_c7d2af]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul st(0), st(1)
call near ptr __ftol2
mov byte ptr [esi + unk_c7d2af], al
loc_724d26:
inc edi
fstp st(0)
mov dword ptr ds:[unk_c7c6f8], edi
loc_724d2f:
pop esi
loc_724d30:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
