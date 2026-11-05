.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWaterManager__AddWaterPolyToZone:near
extern _ZN11CWaterLevel11m_aVerticesE:byte
extern _ZN11CWaterLevel12m_aTrianglesE:byte
extern _ZN11CWaterLevel18m_nNumOfWaterQuadsE:byte
extern _ZN11CWaterLevel22m_nNumOfWaterTrianglesE:byte
extern _ZN11CWaterLevel8m_aQuadsE:byte
extern unk_858b58:byte
extern unk_859a94:byte
extern unk_c22856:byte
extern unk_c22858:byte
extern unk_c22912:byte
public CWaterManager__BuildWaterIndex
public loc_6e7b40
public loc_6e7b60
public loc_6e7b90
public loc_6e7c1a
public loc_6e7c2b
public loc_6e7c40
public loc_6e7c9b
public loc_6e7cb1
public loc_6e7cf7
public loc_6e7cf9
public loc_6e7d02
.text segment byte public use32 'CODE'
CWaterManager__BuildWaterIndex:
sub esp, 018h
push ebx
push ebp
push esi
xor ebp, ebp
push edi
mov dword ptr [esp + 018h], ebp
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e7b40:
fild dword ptr [esp + 018h]
xor ebx, ebx
mov dword ptr [esp + 014h], ebx
fsub dword ptr ds:[unk_859a94]
fld dword ptr ds:[unk_858b58]
fadd st(0), st(1)
jmp short loc_6e7b60
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6e7b60:
fild dword ptr [esp + 014h]
mov eax, dword ptr ds:[_ZN11CWaterLevel18m_nNumOfWaterQuadsE]
xor edi, edi
test eax, eax
fsub dword ptr ds:[unk_859a94]
fst dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858b58]
fstp dword ptr [esp + 01Ch]
jle near ptr loc_6e7c2b
mov esi, offset _ZN11CWaterLevel8m_aQuadsE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6e7b90:
movsx eax, word ptr [esi + 2]
lea eax, [eax + eax*4]
movsx ecx, word ptr [eax*4 + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
fcomp st(2)
fnstsw ax
test ah, 041h
jne short loc_6e7c1a
movsx eax, word ptr [esi]
lea ecx, [eax + eax*4]
shl ecx, 2
movsx edx, word ptr [ecx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e7c1a
movsx eax, word ptr [esi + 4]
lea eax, [eax + eax*4]
movsx edx, word ptr [eax*4 + unk_c22912]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6e7c1a
movsx eax, word ptr [ecx + unk_c22912]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6e7c1a
push 1
push edi
push ebx
push ebp
call near ptr CWaterManager__AddWaterPolyToZone
add esp, 010h
loc_6e7c1a:
mov eax, dword ptr ds:[_ZN11CWaterLevel18m_nNumOfWaterQuadsE]
inc edi
add esi, 0Ah
cmp edi, eax
jl near ptr loc_6e7b90
loc_6e7c2b:
mov edi, dword ptr ds:[_ZN11CWaterLevel22m_nNumOfWaterTrianglesE]
xor esi, esi
test edi, edi
jle near ptr loc_6e7d02
jmp short loc_6e7c40
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e7c40:
movsx eax, word ptr [esi*8 + _ZN11CWaterLevel12m_aTrianglesE]
lea eax, [eax + eax*4]
shl eax, 2
movsx ecx, word ptr [eax + _ZN11CWaterLevel11m_aVerticesE]
movsx eax, word ptr [eax + unk_c22912]
mov dword ptr [esp + 020h], ecx
movsx ecx, word ptr [esi*8 + unk_c22856]
fild dword ptr [esp + 020h]
lea edx, [ecx + ecx*4]
movsx ecx, word ptr [edx*4 + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 020h], ecx
movsx ecx, word ptr [esi*8 + unk_c22858]
fild dword ptr [esp + 020h]
lea edx, [ecx + ecx*4]
mov cx, word ptr [edx*4 + unk_c22912]
cmp ax, cx
mov edx, eax
jl short loc_6e7c9b
mov edx, ecx
loc_6e7c9b:
cmp ax, cx
movsx edx, dx
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
jle short loc_6e7cb1
mov ecx, eax
loc_6e7cb1:
fcomp st(3)
fnstsw ax
test ah, 041h
jne short loc_6e7cf7
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6e7cf9
movsx eax, cx
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6e7cf9
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6e7cf9
push 2
push esi
push ebx
push ebp
call near ptr CWaterManager__AddWaterPolyToZone
add esp, 010h
jmp short loc_6e7cf9
loc_6e7cf7:
fstp st(0)
loc_6e7cf9:
inc esi
cmp esi, edi
jl near ptr loc_6e7c40
loc_6e7d02:
mov eax, dword ptr [esp + 014h]
add eax, 01F4h
inc ebx
cmp eax, 01770h
mov dword ptr [esp + 014h], eax
jl near ptr loc_6e7b60
mov eax, dword ptr [esp + 018h]
fstp st(0)
add eax, 01F4h
fstp st(0)
inc ebp
cmp eax, 01770h
mov dword ptr [esp + 018h], eax
jl near ptr loc_6e7b40
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
