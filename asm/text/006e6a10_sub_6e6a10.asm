.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern __ftol2:near
extern unk_858b58:byte
extern unk_858b90:byte
extern unk_859000:byte
extern unk_859a94:byte
extern unk_c4b94e:byte
extern unk_c4b952:byte
extern unk_c4b956:byte
extern unk_c4d978:byte
public sub_6e6a10
public loc_6e6a3c
public loc_6e6a59
public loc_6e6a88
public loc_6e6b20
public loc_6e6c71
public loc_6e6c91
.text segment byte public use32 'CODE'
sub_6e6a10:
sub esp, 020h
fld dword ptr [esp + 030h]
push ebp
fsub dword ptr [esp + 030h]
fst dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
mov ebp, 1
cmp eax, ebp
mov dword ptr [esp + 034h], ebp
jl short loc_6e6a3c
mov dword ptr [esp + 034h], eax
loc_6e6a3c:
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 038h]
fst dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
cmp eax, ebp
jl short loc_6e6a59
mov ebp, eax
loc_6e6a59:
mov ecx, dword ptr [esp + 034h]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 8], ebp
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_6e6c91
mov edx, dword ptr ds:[TempBufferVerticesStored]
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ebx
push esi
push edi
mov edi, 0C28C0000h
mov ebx, 0FF505050h
loc_6e6a88:
xor esi, esi
test ebp, ebp
mov dword ptr [esp + 02Ch], esi
jle near ptr loc_6e6c71
fild dword ptr [esp + 040h]
inc eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 028h], eax
lea eax, [edx + edx*8]
lea eax, [eax*4 + unk_c4d978]
fmul dword ptr [esp + 010h]
fdiv st(0), st(1)
fadd dword ptr [esp + 03Ch]
fild dword ptr [esp + 028h]
fmul dword ptr [esp + 010h]
fdiv st(0), st(2)
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_859000]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 034h]
fst dword ptr [esp + 01Ch]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fstp st(2)
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859000]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fild dword ptr [esp + 038h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6e6b20:
fild dword ptr [esp + 02Ch]
inc esi
mov dword ptr [esp + 02Ch], esi
mov ebp, dword ptr [esp + 028h]
fmul dword ptr [esp + 048h]
mov dword ptr [eax - 4], ebp
mov word ptr [ecx*2 + TempBufferRenderIndexList], dx
add eax, 090h
fdiv dword ptr [esp + 024h]
add ecx, 6
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 02Ch]
fmul dword ptr [esp + 048h]
fdiv dword ptr [esp + 024h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859000]
fst dword ptr [eax - 090h]
fld st(4)
fstp dword ptr [eax - 0B0h]
fld st(1)
fadd dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [eax - 0ACh]
mov dword ptr [eax - 0A8h], edi
fld dword ptr [esp + 01Ch]
mov dword ptr [eax - 098h], ebx
fmul dword ptr ds:[unk_859000]
mov dword ptr [eax - 070h], ebp
fst dword ptr [esp + 02Ch]
fstp dword ptr [eax - 06Ch]
mov ebp, dword ptr [esp + 02Ch]
fld st(5)
mov dword ptr [esp + 02Ch], esi
fstp dword ptr [eax - 08Ch]
fld st(2)
fadd dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b58]
fsub dword ptr ds:[unk_859a94]
fst dword ptr [esp + 020h]
fstp dword ptr [eax - 088h]
mov dword ptr [eax - 084h], edi
mov dword ptr [eax - 074h], ebx
fld st(4)
fstp dword ptr [eax - 04Ch]
fxch st(1)
fstp dword ptr [eax - 048h]
fld st(2)
fstp dword ptr [eax - 068h]
fstp dword ptr [eax - 064h]
mov dword ptr [eax - 060h], edi
mov dword ptr [eax - 050h], ebx
fld st(2)
fstp dword ptr [eax - 028h]
mov dword ptr [eax - 024h], ebp
mov ebp, dword ptr [esp + 020h]
fld st(1)
fstp dword ptr [eax - 044h]
mov dword ptr [eax - 040h], ebp
mov dword ptr [eax - 03Ch], edi
lea edi, [edx + 1]
mov word ptr [ecx*2 + unk_c4b94e], di
mov dword ptr [eax - 02Ch], ebx
lea ebx, [edx + 2]
mov word ptr [ecx*2 + TempBufferVerticesStored], bx
lea ebp, [edx + 3]
mov word ptr [ecx*2 + unk_c4b952], bp
mov ebp, dword ptr [esp + 014h]
mov word ptr [ecx*2 + TempBufferIndicesStored], di
mov word ptr [ecx*2 + unk_c4b956], bx
add edx, 4
cmp esi, ebp
mov edi, 0C28C0000h
mov ebx, 0FF505050h
jl near ptr loc_6e6b20
mov eax, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
loc_6e6c71:
mov esi, dword ptr [esp + 040h]
inc eax
cmp eax, esi
mov dword ptr [esp + 018h], eax
jl near ptr loc_6e6a88
pop edi
pop esi
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], edx
pop ebx
loc_6e6c91:
pop ebp
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
