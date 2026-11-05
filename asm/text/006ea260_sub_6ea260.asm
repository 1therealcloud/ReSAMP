.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _floor:near
extern _twoPi:byte
extern fOne:byte
extern unk_858c54:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_864e10:byte
extern unk_872024:byte
extern unk_872028:byte
extern unk_8d390c:byte
extern unk_8d3910:byte
extern unk_c228d4:byte
extern unk_c228d8:byte
extern unk_c4b95a:byte
extern unk_c4b95c:byte
extern unk_c4b95e:byte
extern unk_c4b960:byte
extern unk_c4b962:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d974:byte
extern unk_c4d978:byte
extern unk_c4d97c:byte
extern unk_c4d980:byte
extern unk_c4d984:byte
extern unk_c4d994:byte
extern unk_c4d998:byte
extern unk_c4d99c:byte
extern unk_c4d9a0:byte
extern unk_c4d9a4:byte
extern unk_c4d9a8:byte
extern unk_c4d9b8:byte
extern unk_c4d9bc:byte
extern unk_c4d9c0:byte
extern unk_c4d9c4:byte
extern unk_c4d9c8:byte
extern unk_c4d9cc:byte
extern unk_c4d9dc:byte
extern unk_c4d9e0:byte
extern unk_c4d9e4:byte
extern unk_c812ec:byte
public sub_6ea260
public loc_6ea288
public loc_6ea2a6
public loc_6ea2b5
public loc_6ea2f5
public loc_6ea301
public loc_6ea4fa
public loc_6ea4fe
public loc_6ea511
public loc_6ea524
public loc_6ea54b
public loc_6ea54f
public loc_6ea562
public loc_6ea575
.text segment byte public use32 'CODE'
sub_6ea260:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 04Ch
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
and eax, 0FFFh
test eax, eax
push esi
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
push edi
jge short loc_6ea288
fadd dword ptr ds:[unk_858c54]
loc_6ea288:
fmul dword ptr ds:[unk_872028]
mov ebx, dword ptr [ebp + 028h]
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov eax, dword ptr ds:[TempBufferVerticesStored]
xor edi, edi
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 034h], edi
loc_6ea2a6:
cmp ecx, 0FFAh
jge short loc_6ea2b5
cmp eax, 07FCh
jl short loc_6ea301
loc_6ea2b5:
test eax, eax
je short loc_6ea2f5
call near ptr _Z10LittleTestv
mov ecx, dword ptr ds:[TempBufferVerticesStored]
push 1
push 0
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6ea2f5
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_6ea2f5:
xor eax, eax
mov dword ptr ds:[TempBufferVerticesStored], eax
mov dword ptr ds:[TempBufferIndicesStored], eax
loc_6ea301:
lea esi, [eax + eax*8]
mov eax, dword ptr [ebp + 020h]
fld dword ptr [eax]
shl esi, 2
fmul dword ptr [edi*4 + unk_8d390c]
call near ptr __ftol2
mov edx, dword ptr [ebp + 020h]
movzx ecx, al
shl ecx, 018h
or ecx, 0FFFFFFh
mov dword ptr [esi + unk_c4d970], ecx
fld dword ptr [edx]
fmul dword ptr [edi*4 + unk_8d3910]
call near ptr __ftol2
fld dword ptr [edi*4 + unk_8d3910]
mov ecx, dword ptr [ebp + 024h]
movzx eax, al
shl eax, 018h
or eax, 0FFFFFFh
mov dword ptr [esi + unk_c4d994], eax
fmul dword ptr [ecx]
call near ptr __ftol2
fld dword ptr [edi*4 + unk_8d390c]
movzx edx, al
mov eax, dword ptr [ebp + 024h]
shl edx, 018h
or edx, 0FFFFFFh
mov dword ptr [esi + unk_c4d9b8], edx
fmul dword ptr [eax]
call near ptr __ftol2
fild dword ptr [esp + 034h]
movzx ecx, al
mov eax, dword ptr [ebp + 8]
fmul dword ptr ds:[unk_858c84]
shl ecx, 018h
or ecx, 0FFFFFFh
inc edi
mov dword ptr [esi + unk_c4d9dc], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 034h], edi
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c84]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fst dword ptr [esp + 014h]
fmul dword ptr [eax]
fld st(2)
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 4]
fld st(2)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [eax]
fld st(2)
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld st(0)
fmul dword ptr [eax + 4]
mov eax, dword ptr [ebp + 014h]
fld st(2)
fmul dword ptr [ecx + 4]
mov ecx, dword ptr [ebp + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 044h]
fld st(1)
fmul dword ptr [ecx]
fld st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
fmul dword ptr [eax + 4]
fxch st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [ecx]
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 4]
fxch st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d4]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d4]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d8]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d4]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d8]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d4]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[unk_c228d8]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp short loc_6ea4fa
fld dword ptr [esp + 028h]
jmp short loc_6ea4fe
loc_6ea4fa:
fld dword ptr [esp + 030h]
loc_6ea4fe:
fld dword ptr [esp + 020h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ea511
fstp st(0)
fld dword ptr [esp + 020h]
loc_6ea511:
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ea524
fstp st(0)
fld dword ptr [esp + 010h]
loc_6ea524:
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 034h]
add esp, 8
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp short loc_6ea54b
fld dword ptr [esp + 02Ch]
jmp short loc_6ea54f
loc_6ea54b:
fld dword ptr [esp + 034h]
loc_6ea54f:
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ea562
fstp st(0)
fld dword ptr [esp + 024h]
loc_6ea562:
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ea575
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_6ea575:
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
fld dword ptr [esp + 018h]
mov eax, dword ptr ds:[TempBufferVerticesStored]
fsub dword ptr [esp + 01Ch]
lea eax, [eax + eax*8]
shl eax, 2
fstp dword ptr [eax + unk_c4d974]
fld dword ptr [esp + 024h]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d978]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [eax + unk_c4d998]
fld dword ptr [esp + 02Ch]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d99c]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [eax + unk_c4d9bc]
fld dword ptr [esp + 034h]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d9c0]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [eax + unk_c4d9e0]
fld dword ptr [esp + 03Ch]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d9e4]
fstp st(0)
fld dword ptr [esp + 040h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 044h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr [esp + 040h]
fadd dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 044h]
lea eax, [eax + eax*8]
fmul dword ptr ds:[_twoPi]
shl eax, 2
fadd dword ptr [esp + 020h]
fsin
fld dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[unk_858cc4]
fmulp st(1), st(0)
fadd dword ptr [ebx]
mov dword ptr [eax + TempVertexBuffer], edx
mov dword ptr [eax + unk_c4d95c], ecx
fstp dword ptr [eax + unk_c4d960]
fld dword ptr [esp + 048h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 04Ch]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr [esp + 048h]
fadd dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 04Ch]
lea eax, [eax + eax*8]
fmul dword ptr ds:[_twoPi]
shl eax, 2
fadd dword ptr [esp + 020h]
fsin
fld dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[unk_858cc4]
fmulp st(1), st(0)
fadd dword ptr [ebx]
mov dword ptr [eax + unk_c4d97c], edx
mov dword ptr [eax + unk_c4d980], ecx
fstp dword ptr [eax + unk_c4d984]
fld dword ptr [esp + 050h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr [esp + 050h]
fadd dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 054h]
lea eax, [eax + eax*8]
fmul dword ptr ds:[_twoPi]
shl eax, 2
fadd dword ptr [esp + 020h]
fsin
fld dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[unk_858cc4]
fmulp st(1), st(0)
fadd dword ptr [ebx]
mov dword ptr [eax + unk_c4d9a0], edx
mov dword ptr [eax + unk_c4d9a4], ecx
fstp dword ptr [eax + unk_c4d9a8]
fld dword ptr [esp + 058h]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 018h]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 05Ch]
fadd dword ptr ds:[unk_872024]
fmul dword ptr ds:[unk_864e10]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
fsubr dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr [esp + 058h]
fadd dword ptr [esp + 018h]
lea ecx, [eax + eax*8]
shl ecx, 2
fmul dword ptr ds:[_twoPi]
lea esi, [eax + 1]
add esp, 8
fadd dword ptr [esp + 018h]
mov dword ptr [esp + 034h], edi
fsin
fld dword ptr ds:[unk_c812ec]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[unk_858cc4]
fmulp st(1), st(0)
fadd dword ptr [ebx]
mov dword ptr [ecx + unk_c4d9c4], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + unk_c4d9c8], edx
fstp dword ptr [ecx + unk_c4d9cc]
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov word ptr [ecx*2 + TempBufferRenderIndexList], ax
lea edx, [eax + 2]
mov word ptr [ecx*2 + unk_c4b95a], dx
mov word ptr [ecx*2 + unk_c4b95c], si
mov word ptr [ecx*2 + unk_c4b95e], ax
lea esi, [eax + 3]
mov word ptr [ecx*2 + unk_c4b960], si
mov word ptr [ecx*2 + unk_c4b962], dx
add eax, 4
add ecx, 6
cmp edi, 4
mov dword ptr ds:[TempBufferVerticesStored], eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
jl near ptr loc_6ea2a6
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
