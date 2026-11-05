.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10_rwInvSqrtf:near
extern __rpD3D9VertexDeclarationInstV3d:near
extern fOne:byte
extern unk_874f44:byte
public __rpD3D9VertexDeclarationInstTangent
public loc_754e8c
public loc_754eaf
public loc_754ec9
public loc_754ed5
public loc_754f16
public loc_754f40
public loc_754f58
public loc_754f90
public loc_755049
public loc_7550b2
public loc_755121
public loc_75512b
public loc_75513f
public loc_75516c
public loc_7551bb
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstTangent:
sub esp, 050h
push ebx
push ebp
mov ebp, dword ptr [esp + 06Ch]
push esi
push edi
push 01050Dh
mov eax, dword ptr [ebp + 03Ch]
mov dword ptr [esp + 03Ch], eax
lea esi, [eax + eax*2]
mov eax, dword ptr ds:[_RwEngineInstance]
shl esi, 2
push esi
call dword ptr [eax + 0134h]
mov ecx, esi
mov ebx, eax
mov edx, ecx
xor eax, eax
mov edi, ebx
add esp, 8
shr ecx, 2
rep stosd
mov ecx, edx
lea edx, [esp + 030h]
and ecx, 3
push 0
rep stosb
mov eax, dword ptr [ebp + 8]
push edx
mov edx, dword ptr [ebp + 038h]
mov dword ptr [esp + 02Ch], ebx
mov ecx, dword ptr [eax]
add edx, edx
push edx
push 0
push eax
call dword ptr [ecx + 02Ch]
mov eax, dword ptr [ebp + 4]
lea edi, [ebp + 040h]
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 018h], edi
loc_754e8c:
mov ecx, dword ptr [edi + 01Ch]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [ebp + 0Ch]
lea esi, [edx + ecx*2]
mov ecx, dword ptr [edi]
cmp eax, 5
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 028h], ecx
jne short loc_754eaf
sub ecx, 2
mov dword ptr [esp + 028h], ecx
loc_754eaf:
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 010h], eax
jle near ptr loc_75513f
lea edx, [esi + 4]
lea ebp, [esi + 2]
mov dword ptr [esp + 014h], edx
jmp short loc_754ed5
loc_754ec9:
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
loc_754ed5:
mov ecx, dword ptr [esp + 074h]
cmp dword ptr [ecx + 0Ch], 4
jne short loc_754f16
mov edi, dword ptr [edi + 4]
xor ecx, ecx
mov cx, word ptr [esi + eax*2]
xor esi, esi
mov si, word ptr [edx]
mov eax, ecx
xor ecx, ecx
add eax, edi
mov cx, word ptr [ebp]
add esi, edi
add ecx, edi
mov edi, dword ptr [esp + 010h]
add edi, 3
add ebp, 6
add edx, 6
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 014h], edx
jmp short loc_754f90
loc_754f16:
xor ecx, ecx
test al, 1
je short loc_754f40
mov edi, dword ptr [edi + 4]
mov cx, word ptr [ebp]
xor eax, eax
add ecx, edi
mov ax, word ptr [edx]
mov edx, dword ptr [esp + 020h]
add eax, edi
mov edi, dword ptr [esp + 010h]
xor esi, esi
mov si, word ptr [edx + edi*2]
mov edi, dword ptr [esp + 018h]
jmp short loc_754f58
loc_754f40:
mov cx, word ptr [esi + eax*2]
mov esi, dword ptr [edi + 4]
mov eax, ecx
xor ecx, ecx
mov cx, word ptr [ebp]
add eax, esi
add ecx, esi
xor esi, esi
mov si, word ptr [edx]
loc_754f58:
mov edx, dword ptr [edi + 4]
add ebp, 2
add esi, edx
mov edx, dword ptr [esp + 010h]
inc edx
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 014h]
add edx, 2
cmp eax, ecx
mov dword ptr [esp + 014h], edx
je near ptr loc_75512b
cmp eax, esi
je near ptr loc_75512b
cmp ecx, esi
je near ptr loc_75512b
loc_754f90:
mov ebx, dword ptr [esp + 06Ch]
lea edi, [ecx + ecx*2]
lea edx, [eax + eax*2]
lea ebp, [esi + esi*2]
shl edi, 2
shl edx, 2
fld dword ptr [edi + ebx*1]
fsub dword ptr [edx + ebx*1]
mov ebx, dword ptr [esp + 070h]
shl ebp, 2
fstp dword ptr [esp + 048h]
fld dword ptr [ebx + ecx*8]
fsub dword ptr [ebx + eax*8]
fld dword ptr [ebx + ecx*8 + 4]
fsub dword ptr [ebx + eax*8 + 4]
lea ecx, [ebx + eax*8 + 4]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 06Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [ecx + ebp*1]
fsub dword ptr [edx + ecx*1]
fstp dword ptr [esp + 054h]
fld dword ptr [ebx + esi*8]
fsub dword ptr [ebx + eax*8]
mov eax, dword ptr [esp + 034h]
fld dword ptr [ebx + esi*8 + 4]
fsub dword ptr [eax]
mov ebx, dword ptr [esp + 024h]
fst dword ptr [esp + 05Ch]
fmulp st(2), st(0)
fmul dword ptr [esp + 050h]
fsubp st(1), st(0)
fld st(0)
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 048h]
fsubp st(1), st(0)
fstp dword ptr [esp + 040h]
fld st(0)
fabs
fcomp dword ptr ds:[unk_874f44]
fnstsw ax
and eax, 04100h
jne short loc_755049
fdivr dword ptr ds:[fOne]
fmul dword ptr [esp + 040h]
fld dword ptr [edx + ebx*1]
fsub st(0), st(1)
fstp dword ptr [edx + ebx*1]
fld dword ptr [edi + ebx*1]
fsub st(0), st(1)
fstp dword ptr [edi + ebx*1]
fld dword ptr [ebx + ebp*1]
fsub st(0), st(1)
fstp dword ptr [ebx + ebp*1]
loc_755049:
mov ecx, dword ptr [esp + 06Ch]
fstp st(0)
fld dword ptr [edi + ecx*1 + 4]
fsub dword ptr [edx + ecx*1 + 4]
fld dword ptr [ecx + ebp*1 + 4]
fsub dword ptr [edx + ecx*1 + 4]
fld st(2)
fstp dword ptr [esp + 03Ch]
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 05Ch]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp st(1)
fld dword ptr [esp + 03Ch]
fabs
fcomp dword ptr ds:[unk_874f44]
fnstsw ax
and eax, 04100h
jne short loc_7550b2
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 03Ch]
fmulp st(1), st(0)
fld dword ptr [edx + ebx*1 + 4]
fsub st(0), st(1)
fstp dword ptr [edx + ebx*1 + 4]
fld dword ptr [edi + ebx*1 + 4]
fsub st(0), st(1)
fstp dword ptr [edi + ebx*1 + 4]
fld dword ptr [ebx + ebp*1 + 4]
fsub st(0), st(1)
fstp dword ptr [ebx + ebp*1 + 4]
loc_7550b2:
fstp st(0)
fld dword ptr [edi + ecx*1 + 8]
fsub dword ptr [edx + ecx*1 + 8]
fld dword ptr [ecx + ebp*1 + 8]
fsub dword ptr [edx + ecx*1 + 8]
fxch st(2)
fstp dword ptr [esp + 03Ch]
lea eax, [edx + ecx*1 + 8]
fxch st(1)
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 05Ch]
fmul st(0), st(2)
fsubp st(1), st(0)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 03Ch]
fabs
fcomp dword ptr ds:[unk_874f44]
fnstsw ax
and eax, 04100h
jne short loc_755121
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 03Ch]
lea edx, [edx + ebx*1 + 8]
lea edi, [edi + ebx*1 + 8]
lea ebp, [ebx + ebp*1 + 8]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub st(0), st(1)
fstp dword ptr [edx]
fld dword ptr [edi]
fsub st(0), st(1)
fstp dword ptr [edi]
fld dword ptr [ebp]
fsub st(0), st(1)
fstp dword ptr [ebp]
loc_755121:
mov ebp, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
fstp st(0)
loc_75512b:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 010h]
cmp eax, ecx
jl near ptr loc_754ec9
mov ebp, dword ptr [esp + 074h]
loc_75513f:
mov eax, dword ptr [esp + 02Ch]
add edi, 024h
dec eax
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 02Ch], eax
jne near ptr loc_754e8c
mov ebp, dword ptr [ebp + 8]
push ebp
mov edx, dword ptr [ebp]
call dword ptr [edx + 030h]
mov ebp, dword ptr [esp + 038h]
test ebp, ebp
jle short loc_7551bb
lea esi, [ebx + 8]
mov edi, ebp
loc_75516c:
fld dword ptr [esi - 4]
fld dword ptr [esi - 8]
fld dword ptr [esi]
fld st(2)
fmul st(0), st(3)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 06Ch]
fstp st(0)
fstp st(0)
fstp st(0)
push eax
call near ptr _Z10_rwInvSqrtf
fld st(0)
fmul dword ptr [esi - 8]
add esp, 4
add esi, 0Ch
dec edi
fstp dword ptr [esi - 014h]
fld dword ptr [esi - 010h]
fmul st(0), st(1)
fstp dword ptr [esi - 010h]
fld dword ptr [esi - 0Ch]
fmul st(0), st(1)
fstp dword ptr [esi - 0Ch]
fstp st(0)
jne short loc_75516c
loc_7551bb:
mov ecx, dword ptr [esp + 078h]
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 064h]
push ecx
push ebp
push ebx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV3d
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
mov esi, eax
call dword ptr [ecx + 0138h]
add esp, 018h
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 050h
ret
db 090h,090h,090h
.text ends
end
