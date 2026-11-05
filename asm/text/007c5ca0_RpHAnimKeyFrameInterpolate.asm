.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern __rwSqrt:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_85f0a0:byte
extern unk_863e2c:byte
extern unk_864e0c:byte
extern unk_86d2a4:byte
extern unk_86d2a8:byte
extern unk_86d2ac:byte
extern unk_86d2b0:byte
extern unk_874e64:byte
extern unk_874e68:byte
extern unk_874e6c:byte
extern unk_874e70:byte
extern unk_874e74:byte
extern unk_874e78:byte
extern unk_874e7c:byte
extern unk_874e80:byte
extern unk_874e84:byte
extern unk_874e88:byte
extern unk_874e8c:byte
extern unk_874e90:byte
public _RpHAnimKeyFrameInterpolate
public loc_7c5d3f
public loc_7c5d87
public loc_7c5d92
public loc_7c5db1
public loc_7c5e28
public loc_7c5ed0
public loc_7c5f91
public loc_7c6061
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameInterpolate:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 010h]
fld dword ptr [edi + 8]
fmul dword ptr [esi + 8]
fld dword ptr [esi + 0Ch]
fmul dword ptr [edi + 0Ch]
faddp st(1), st(0)
fld dword ptr [edi + 010h]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fld dword ptr [esi + 014h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esi + 4]
fld dword ptr [edi + 4]
fsub dword ptr [esi + 4]
fdivp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 018h]
fsub dword ptr [esi + 018h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esi + 018h]
fstp dword ptr [ebx + 018h]
fld dword ptr [edi + 01Ch]
fsub dword ptr [esi + 01Ch]
fmul dword ptr [esp + 014h]
fadd dword ptr [esi + 01Ch]
fstp dword ptr [ebx + 01Ch]
fld dword ptr [edi + 020h]
fsub dword ptr [esi + 020h]
fmul dword ptr [esp + 014h]
fadd dword ptr [esi + 020h]
fstp dword ptr [ebx + 020h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7c5d3f
fchs
fld dword ptr [edi + 8]
fchs
fstp dword ptr [edi + 8]
fld dword ptr [edi + 0Ch]
fchs
fstp dword ptr [edi + 0Ch]
fld dword ptr [edi + 010h]
fchs
fstp dword ptr [edi + 010h]
fld dword ptr [edi + 014h]
fchs
fstp dword ptr [edi + 014h]
loc_7c5d3f:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
fcom dword ptr ds:[unk_863e2c]
fnstsw ax
and eax, 0100h
je near ptr loc_7c6061
fst dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 07FFFFFFFh
cmp eax, 03F800000h
jl short loc_7c5d92
test ecx, ecx
fstp st(0)
jle short loc_7c5d87
fld dword ptr ds:[fZero]
jmp near ptr loc_7c5f91
loc_7c5d87:
fld dword ptr ds:[_Pi]
jmp near ptr loc_7c5f91
loc_7c5d92:
cmp eax, 03F000000h
jge near ptr loc_7c5e28
cmp eax, 023000000h
jg short loc_7c5db1
fstp st(0)
fld dword ptr ds:[unk_858fe4]
jmp near ptr loc_7c5f91
loc_7c5db1:
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_874e90]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e8c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e88]
fmul st(0), st(1)
fadd dword ptr ds:[unk_874e84]
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e80]
fmul st(0), st(1)
fadd dword ptr ds:[unk_85f0a0]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul st(0), st(2)
fadd dword ptr ds:[unk_874e74]
fmul st(0), st(2)
fsub dword ptr ds:[unk_874e70]
fmul st(0), st(2)
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(2)
fsubr dword ptr ds:[unk_874e6c]
fsubp st(2), st(0)
fxch st(1)
fsubr dword ptr ds:[unk_874e68]
fxch st(1)
fstp st(0)
jmp near ptr loc_7c5f91
loc_7c5e28:
test ecx, ecx
jge near ptr loc_7c5ed0
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
call near ptr __rwSqrt
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_874e90]
add esp, 4
fadd dword ptr ds:[unk_874e8c]
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
fsub dword ptr ds:[unk_874e6c]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[unk_874e64]
jmp near ptr loc_7c5f91
loc_7c5ed0:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fstp st(0)
push ecx
call near ptr __rwSqrt
fld st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_874e90]
mov edx, dword ptr [esp + 014h]
add esp, 4
and edx, 0FFFFF000h
fadd dword ptr ds:[unk_874e8c]
mov dword ptr [esp + 010h], edx
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e88]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_874e84]
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e80]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_85f0a0]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_874e7c]
fsub dword ptr ds:[unk_874e78]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[unk_874e74]
fmul dword ptr [esp + 018h]
fsub dword ptr ds:[unk_874e70]
fmul dword ptr [esp + 018h]
fadd dword ptr ds:[fOne]
fdivp st(1), st(0)
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fsubr dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fdivp st(1), st(0)
faddp st(1), st(0)
fadd dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp st(1)
loc_7c5f91:
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
fadd st(0), st(1)
fdivr dword ptr ds:[fOne]
fld st(1)
fmul dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
fadd st(0), st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fxch st(1)
fmul dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
fadd st(0), st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fstp st(0)
loc_7c6061:
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fstp dword ptr [ebx + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebx + 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fstp dword ptr [ebx + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 014h]
pop edi
pop esi
faddp st(1), st(0)
fstp dword ptr [ebx + 014h]
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
