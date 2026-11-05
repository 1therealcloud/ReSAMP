.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _tracksDatLineCount_iNumberOfTrackNodes:byte
extern fOne:byte
extern fZero:byte
extern pTrackNodes:byte
extern unk_858c48:byte
extern unk_859040:byte
public _sub_6F59E0
public loc_6f5a06
public loc_6f5a67
public loc_6f5a78
public loc_6f5b8d
.text segment byte public use32 'CODE'
_sub_6F59E0:
mov eax, dword ptr [esp + 8]
sub esp, 02Ch
push edi
mov edi, dword ptr [eax*4 + _tracksDatLineCount_iNumberOfTrackNodes]
xor ecx, ecx
test edi, edi
jle near ptr loc_6f5b8d
push ebx
push ebp
mov ebp, dword ptr [eax*4 + pTrackNodes]
push esi
lea ebx, [ebp + 6]
loc_6f5a06:
lea esi, [ecx + 1]
mov eax, esi
cdq
idiv edi
movzx eax, word ptr [ebx]
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_859040]
fsubr dword ptr [esp + 040h]
fstp dword ptr [esp + 010h]
lea eax, [edx + edx*4]
movzx eax, word ptr [ebp + eax*2 + 6]
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_859040]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6f5a67
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_6f5a78
loc_6f5a67:
mov ecx, esi
add ebx, 0Ah
cmp ecx, edi
jl short loc_6f5a06
pop esi
pop ebp
pop ebx
pop edi
add esp, 02Ch
ret
loc_6f5a78:
lea edx, [edx + edx*4]
lea eax, [ebp + edx*2]
movsx edx, word ptr [eax]
mov dword ptr [esp + 014h], edx
movsx edx, word ptr [eax + 2]
fild dword ptr [esp + 014h]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 014h], edx
lea ecx, [ecx + ecx*4]
movsx edx, word ptr [ebp + ecx*2]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_858c48]
lea eax, [ebp + ecx*2]
movsx ecx, word ptr [eax + 2]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
movsx edx, word ptr [eax + 4]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 010h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fmul dword ptr [esp + 044h]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 044h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 044h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 024h]
fadd st(0), st(2)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 010h]
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fxch st(1)
mov ecx, dword ptr [esp + 018h]
fmul st(0), st(1)
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
pop esi
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
fstp st(0)
pop ebp
mov dword ptr [eax + 8], ecx
pop ebx
loc_6f5b8d:
pop edi
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
