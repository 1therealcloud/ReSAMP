.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_80b730:near
extern unk_8e26e0:byte
public sub_80ba30
public loc_80ba8b
public loc_80ba92
public loc_80bc07
public loc_80bc1e
public loc_80bc31
public loc_80bc33
public loc_80bc40
public loc_80bc4f
public loc_80bc7e
public loc_80bc80
.text segment byte public use32 'CODE'
sub_80ba30:
sub esp, 08Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 0A8h]
push esi
push edi
mov ecx, 8
mov eax, dword ptr [ebp + 014h]
lea edi, [esp + 07Ch]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 0A4h]
mov esi, eax
rep movsd
mov ecx, dword ptr [esp + 0A8h]
mov ebx, dword ptr [eax + ecx*4 + 010h]
mov edi, dword ptr [eax + ecx*4]
mov eax, ebx
sub eax, edi
cmp eax, 1
jle near ptr loc_80bc40
xor edx, edx
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], edx
mov dword ptr [esp + 074h], edx
mov dword ptr [esp + 078h], edx
jmp short loc_80ba92
loc_80ba8b:
mov ecx, dword ptr [esp + 0A8h]
loc_80ba92:
sar eax, 1
add eax, edi
lea edx, [esp + 07Ch]
mov esi, eax
mov eax, dword ptr ds:[unk_8e26e0]
mov dword ptr [esp + ecx*4 + 08Ch], esi
lea ecx, [esp + 014h]
push ecx
push edx
mov edx, dword ptr [esp + 0A8h]
lea ecx, [esp + 074h]
push eax
push ecx
push edx
mov byte ptr [esp + 040h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
call near ptr sub_80b730
fld dword ptr [ebp]
fsub dword ptr [esp + 028h]
add esp, 014h
fstp dword ptr [esp + 040h]
fld dword ptr [ebp + 4]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 044h]
fld dword ptr [ebp + 8]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 048h]
fld dword ptr [ebp + 0Ch]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [ebp + 010h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 050h]
fld dword ptr [ebp + 014h]
fsub dword ptr [esp + 028h]
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne near ptr loc_80bc07
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne near ptr loc_80bc07
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 040h]
fld dword ptr [esp + 018h]
fmul st(0), st(2)
fld dword ptr [esp + 01Ch]
fmul st(0), st(3)
fld dword ptr [esp + 020h]
fmul st(0), st(4)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fmul st(0), st(4)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 044h]
fmul st(0), st(3)
fld dword ptr [esp + 048h]
fmul st(0), st(4)
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(4)
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 050h]
fmul st(0), st(4)
fstp dword ptr [esp + 068h]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 030h]
fstp st(1)
fsub dword ptr [esp + 060h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 064h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 068h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fxch st(4)
fadd st(0), st(5)
fdivp st(4), st(0)
fxch st(3)
fsubp st(5), st(0)
fstp st(2)
fstp st(1)
fstp st(0)
fstp st(0)
loc_80bc07:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_80bc1e
fstp st(0)
mov edi, esi
jmp short loc_80bc33
loc_80bc1e:
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_80bc4f
fstp st(0)
loc_80bc31:
mov ebx, esi
loc_80bc33:
mov eax, ebx
sub eax, edi
cmp eax, 1
jg near ptr loc_80ba8b
loc_80bc40:
fld dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 08Ch
ret
loc_80bc4f:
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_80bc7e
mov eax, dword ptr [esp + 0A8h]
mov edx, dword ptr [esp + 0ACh]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + eax*4 + 08Ch]
mov dword ptr [edx + eax*4], ecx
jmp short loc_80bc80
loc_80bc7e:
fstp st(0)
loc_80bc80:
fld dword ptr [esp + 028h]
fcompp
fnstsw ax
test ah, 5
jp short loc_80bc31
mov edi, esi
jmp short loc_80bc33
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
