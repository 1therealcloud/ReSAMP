.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_858b8c:byte
public sub_6958f0
public loc_695905
public loc_695937
public loc_695953
public loc_69596e
public loc_695988
public loc_695a20
public loc_695a2d
public loc_695a5c
public loc_695aad
public loc_695ab6
public loc_695ade
public loc_695af6
.text segment byte public use32 'CODE'
sub_6958f0:
sub esp, 048h
push esi
mov esi, dword ptr [esp + 054h]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_695905
lea edx, [esi + 4]
loc_695905:
test eax, eax
push edi
mov edi, dword ptr [edx]
mov dword ptr [esp + 020h], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 028h], edx
je short loc_695937
lea edx, [eax + 010h]
mov edi, dword ptr [edx]
mov dword ptr [esp + 014h], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], edx
jmp short loc_695953
loc_695937:
fld dword ptr [esi + 010h]
mov dword ptr [esp + 01Ch], 0
fsin
fchs
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 010h]
fcos
fstp dword ptr [esp + 018h]
loc_695953:
test eax, eax
pop edi
je short loc_69596e
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
jmp short loc_695988
loc_69596e:
fld dword ptr [esi + 010h]
mov dword ptr [esp + 0Ch], 0
fcos
fstp dword ptr [esp + 4]
fld dword ptr [esi + 010h]
fsin
fstp dword ptr [esp + 8]
loc_695988:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, eax
mov esi, dword ptr [edx]
mov dword ptr [esp + 034h], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 0Ch
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [ecx + 4]
cmp eax, 3
mov dword ptr [esp + 038h], esi
mov dword ptr [esp + 02Ch], edx
pop esi
jge near ptr loc_695a5c
test eax, eax
fld dword ptr [esp + 030h]
fsub dword ptr ds:[unk_858b8c]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(1)
fld dword ptr [esp + 4]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fadd dword ptr [esp + 018h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 8]
jne short loc_695a20
fld dword ptr [esp + 028h]
jmp short loc_695a2d
loc_695a20:
cmp eax, 2
jne near ptr loc_695af6
fld dword ptr [esp + 034h]
loc_695a2d:
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
jmp near ptr loc_695ade
loc_695a5c:
cmp eax, 3
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858b8c]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(1)
fld dword ptr [esp + 4]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fadd dword ptr [esp + 018h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 8]
jne short loc_695aad
fld dword ptr [esp + 028h]
jmp short loc_695ab6
loc_695aad:
cmp eax, 5
jne short loc_695af6
fld dword ptr [esp + 034h]
loc_695ab6:
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fxch st(1)
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 044h]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
loc_695ade:
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_695af6:
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
add esp, 048h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
