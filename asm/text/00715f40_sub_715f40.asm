.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern g_blendDist_:byte
extern unk_858628:byte
extern unk_858a10:byte
extern unk_858b14:byte
extern unk_858b3c:byte
extern unk_858b90:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_872880:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c6aa58:byte
extern unk_c6aa5c:byte
extern unk_c6aab0:byte
extern unk_c6ab64:byte
extern unk_c6ac18:byte
extern unk_c6ac1c:byte
extern unk_c6ac20:byte
extern unk_c6b488:byte
extern unk_c6b48c:byte
extern unk_c6b490:byte
extern unk_c6bcf8:byte
public sub_715f40
public loc_715fc7
public loc_715fd6
public loc_715ff0
public loc_71619b
public loc_7161c7
public loc_7161cc
public loc_716250
public loc_716367
.text segment byte public use32 'CODE'
sub_715f40:
sub esp, 03Ch
push ebx
push ebp
push esi
push edi
call near ptr _rand
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
mov eax, dword ptr [esp + 050h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b90]
fadd dword ptr ds:[fOne]
fld dword ptr ds:[g_blendDist_]
fmul st(0), st(1)
fst dword ptr [esp + 010h]
fld st(1)
fmul dword ptr ds:[unk_858628]
fst dword ptr [esp + 01Ch]
fld st(1)
fstp dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_858a10]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
je near ptr loc_71619b
mov ecx, dword ptr [eax]
fmul dword ptr ds:[unk_858b3c]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
call near ptr __ftol2
mov ebp, eax
xor ebx, ebx
loc_715fc7:
mov eax, dword ptr ds:[unk_c6aa5c]
xor esi, esi
test eax, eax
jle near ptr loc_716367
loc_715fd6:
mov cl, byte ptr [esi + unk_c6aab0]
test cl, cl
je short loc_715ff0
inc esi
cmp esi, eax
jl short loc_715fd6
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 03Ch
ret
loc_715ff0:
cmp esi, -1
je near ptr loc_716367
mov byte ptr [esi + unk_c6aab0], 1
mov byte ptr [esi + unk_c6ab64], 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872880]
call near ptr __ftol2
mov ecx, 024h
sub ecx, eax
mov dword ptr [esi*4 + unk_c6bcf8], ecx
lea esi, [esi + esi*2]
shl esi, 2
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fadd dword ptr [esp + 010h]
fstp dword ptr [esi + unk_c6b488]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
fadd dword ptr [esp + 014h]
fstp dword ptr [esi + unk_c6b48c]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
mov edi, ebp
neg edi
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
fadd dword ptr [esp + 018h]
fstp dword ptr [esi + unk_c6b490]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
mov edx, ebp
sub edx, edi
mov dword ptr [esp + 050h], edx
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 050h]
call near ptr __ftol2
add eax, edi
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esi + unk_c6ac18]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
mov eax, ebp
sub eax, edi
mov dword ptr [esp + 050h], eax
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 050h]
call near ptr __ftol2
add eax, edi
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esi + unk_c6ac1c]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
mov ecx, ebp
sub ecx, edi
mov dword ptr [esp + 050h], ecx
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 050h]
call near ptr __ftol2
mov edx, dword ptr [esi + unk_c6ac18]
add eax, edi
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
mov eax, dword ptr [esi + unk_c6ac1c]
inc ebx
cmp ebx, 5
fadd dword ptr [esp + 048h]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 044h], eax
fst dword ptr [esi + unk_c6ac20]
fstp dword ptr [esp + 048h]
jl near ptr loc_715fc7
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 03Ch
ret
loc_71619b:
mov eax, dword ptr ds:[unk_b6f03c]
fstp st(0)
test eax, eax
fld dword ptr ds:[unk_c6aa58]
fld dword ptr ds:[unk_c6aa58]
fld dword ptr ds:[unk_c6aa58]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 050h]
je short loc_7161c7
add eax, 030h
jmp short loc_7161cc
loc_7161c7:
mov eax, offset unk_b6f02c
loc_7161cc:
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
fsub dword ptr [esp + 010h]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], ecx
fstp dword ptr [esp + 028h]
mov dword ptr [esp + 044h], edx
fld dword ptr [esp + 020h]
mov dword ptr [esp + 048h], eax
fsub dword ptr [esp + 014h]
xor edi, edi
mov esi, offset unk_c6b48c
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 030h]
fld st(1)
fchs
fstp dword ptr [esp + 024h]
fxch st(1)
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 034h]
fld st(0)
fchs
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 050h]
fchs
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 03Ch]
jmp short loc_716250
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_716250:
mov byte ptr [edi + unk_c6aab0], 1
mov byte ptr [edi + unk_c6ab64], 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_872880]
call near ptr __ftol2
mov ecx, 024h
sub ecx, eax
mov dword ptr [edi*4 + unk_c6bcf8], ecx
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 028h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esi - 4]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esi]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 030h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esi + 4]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 034h]
fadd dword ptr [esp + 024h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esi - 0874h]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 038h]
fadd dword ptr [esp + 020h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esi - 0870h]
call near ptr _rand
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
inc edi
add esi, 0Ch
cmp edi, 0B4h
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 03Ch]
fadd dword ptr [esp + 01Ch]
fadd dword ptr [esp + 048h]
fstp dword ptr [esi - 0878h]
jl near ptr loc_716250
loc_716367:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
