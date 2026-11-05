.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel11m_aVerticesE:byte
extern fOne:byte
extern g_blendDist_:byte
extern unk_858b44:byte
extern unk_c22912:byte
extern unk_c22914:byte
extern unk_c22918:byte
extern unk_c2291c:byte
public sub_6e5e90
public loc_6e5f2b
public loc_6e5f37
public loc_6e608b
public loc_6e6166
public loc_6e6168
public loc_6e6176
public loc_6e6181
public loc_6e619e
.text segment byte public use32 'CODE'
sub_6e5e90:
sub esp, 010h
mov ecx, dword ptr [esp + 014h]
movsx edx, word ptr [ecx]
lea edx, [edx + edx*4]
shl edx, 2
movsx eax, word ptr [edx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 8], eax
push ebx
push ebp
fild dword ptr [esp + 010h]
push esi
push edi
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne near ptr loc_6e619e
movsx eax, word ptr [ecx + 2]
lea ebx, [eax + eax*4]
shl ebx, 2
movsx ebp, word ptr [ebx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 024h], ebp
fild dword ptr [esp + 024h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 1
jne near ptr loc_6e619e
movsx eax, word ptr [ecx + 4]
lea esi, [eax + eax*4]
mov ax, word ptr [edx + unk_c22912]
shl esi, 2
mov di, word ptr [esi + unk_c22912]
cmp ax, di
movsx edi, di
movsx eax, ax
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 010h], eax
jge short loc_6e5f2b
fild dword ptr [esp + 010h]
fst dword ptr [esp + 01Ch]
fild dword ptr [esp + 024h]
jmp short loc_6e5f37
loc_6e5f2b:
fild dword ptr [esp + 024h]
fild dword ptr [esp + 010h]
fst dword ptr [esp + 01Ch]
loc_6e5f37:
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 1
jne near ptr loc_6e619e
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp near ptr loc_6e619e
mov eax, dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 014h]
sub ebp, eax
mov dword ptr [esp + 028h], ebp
fidiv dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 010h]
sub edi, ebp
mov dword ptr [esp + 028h], edi
mov ax, word ptr [edx + _ZN11CWaterLevel11m_aVerticesE]
cmp ax, word ptr [esi + _ZN11CWaterLevel11m_aVerticesE]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 01Ch]
fidiv dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
jne near ptr loc_6e608b
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_6e619e
fld dword ptr [esi + unk_c22914]
mov esi, dword ptr [esp + 038h]
test esi, esi
fsub dword ptr [edx + unk_c22914]
mov edi, dword ptr [esp + 034h]
fmul dword ptr [esp + 028h]
fld dword ptr [ebx + unk_c22914]
fsub dword ptr [edx + unk_c22914]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fadd dword ptr [edx + unk_c22914]
fstp dword ptr [edi]
je near ptr loc_6e6168
movsx edx, word ptr [ecx + 2]
movsx eax, word ptr [ecx]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c22918]
movsx edx, word ptr [ecx + 4]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c22918]
fmul dword ptr [esp + 024h]
fld dword ptr [edx*4 + unk_c22918]
fsub dword ptr [eax*4 + unk_c22918]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c22918]
fstp dword ptr [esi]
movsx edx, word ptr [ecx + 4]
movsx eax, word ptr [ecx]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c2291c]
movsx edx, word ptr [ecx + 2]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c2291c]
fmul dword ptr [esp + 028h]
fld dword ptr [edx*4 + unk_c2291c]
fsub dword ptr [eax*4 + unk_c2291c]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c2291c]
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [eax]
jmp near ptr loc_6e6168
loc_6e608b:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 1
jne near ptr loc_6e619e
fld dword ptr ds:[fOne]
mov edi, dword ptr [esp + 034h]
fsub dword ptr [esp + 024h]
fld dword ptr [esi + unk_c22914]
mov esi, dword ptr [esp + 038h]
test esi, esi
fsub dword ptr [ebx + unk_c22914]
fmul dword ptr [esp + 028h]
fld dword ptr [edx + unk_c22914]
fsub dword ptr [ebx + unk_c22914]
fmul st(0), st(2)
faddp st(1), st(0)
fadd dword ptr [ebx + unk_c22914]
fstp dword ptr [edi]
je near ptr loc_6e6166
movsx edx, word ptr [ecx]
movsx eax, word ptr [ecx + 2]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c22918]
movsx edx, word ptr [ecx + 4]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c22918]
fmul st(0), st(1)
fld dword ptr [edx*4 + unk_c22918]
fsub dword ptr [eax*4 + unk_c22918]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c22918]
fstp dword ptr [esi]
movsx edx, word ptr [ecx]
movsx eax, word ptr [ecx + 2]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c2291c]
movsx edx, word ptr [ecx + 4]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c2291c]
fmul st(0), st(1)
fld dword ptr [edx*4 + unk_c2291c]
fsub dword ptr [eax*4 + unk_c2291c]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c2291c]
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [eax]
loc_6e6166:
fstp st(0)
loc_6e6168:
fld dword ptr [edi]
fsub dword ptr ds:[unk_858b44]
fcomp dword ptr [esp + 030h]
fnstsw ax
loc_6e6176:
test ah, 041h
jne short loc_6e6181
test byte ptr [ecx + 6], 4
jne short loc_6e619e
loc_6e6181:
fld dword ptr [edi]
fadd dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jnp short loc_6e619e
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
loc_6e619e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
