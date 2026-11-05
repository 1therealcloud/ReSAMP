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
public sub_6e5bb0
public loc_6e5d6a
public loc_6e5e40
public loc_6e5e5b
public loc_6e5e6e
public loc_6e5e78
public loc_6e5e7a
public loc_6e5e7c
.text segment byte public use32 'CODE'
sub_6e5bb0:
sub esp, 010h
mov ecx, dword ptr [esp + 014h]
movsx edx, word ptr [ecx]
lea edx, [edx + edx*4]
shl edx, 2
movsx eax, word ptr [edx + _ZN11CWaterLevel11m_aVerticesE]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
push ebx
push ebp
fild dword ptr [esp + 8]
push esi
push edi
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 1
jne near ptr loc_6e5e6e
movsx eax, word ptr [ecx + 2]
lea edi, [eax + eax*4]
shl edi, 2
movsx ebp, word ptr [edi + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 1
jne near ptr loc_6e5e6e
movsx eax, word ptr [edx + unk_c22912]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne near ptr loc_6e5e6e
movsx eax, word ptr [ecx + 4]
lea esi, [eax + eax*4]
shl esi, 2
movsx ebx, word ptr [esi + unk_c22912]
mov dword ptr [esp + 01Ch], ebx
fild dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 1
jne near ptr loc_6e5e6e
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 024h]
sub ebp, eax
mov dword ptr [esp + 028h], ebp
fidiv dword ptr [esp + 028h]
mov eax, dword ptr [esp + 018h]
sub ebx, eax
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
fidiv dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_6e5d6a
fld dword ptr [esi + unk_c22914]
mov esi, dword ptr [esp + 034h]
fsub dword ptr [edx + unk_c22914]
fmul st(0), st(1)
fld dword ptr [edi + unk_c22914]
mov edi, dword ptr [esp + 038h]
test edi, edi
fsub dword ptr [edx + unk_c22914]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fadd dword ptr [edx + unk_c22914]
fstp dword ptr [esi]
je near ptr loc_6e5e7a
movsx edx, word ptr [ecx + 4]
movsx eax, word ptr [ecx]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c22918]
movsx edx, word ptr [ecx + 2]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c22918]
fmul st(0), st(1)
fld dword ptr [edx*4 + unk_c22918]
fsub dword ptr [eax*4 + unk_c22918]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c22918]
fstp dword ptr [edi]
movsx edx, word ptr [ecx + 4]
movsx eax, word ptr [ecx]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c2291c]
movsx edx, word ptr [ecx + 2]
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
jmp near ptr loc_6e5e40
loc_6e5d6a:
fsubr dword ptr ds:[fOne]
movsx eax, word ptr [ecx + 6]
fld dword ptr ds:[fOne]
lea eax, [eax + eax*4]
fsub dword ptr [esp + 028h]
fld dword ptr [esi + unk_c22914]
mov esi, dword ptr [esp + 034h]
fsub dword ptr [eax*4 + unk_c22914]
fmul st(0), st(1)
fld dword ptr [edi + unk_c22914]
mov edi, dword ptr [esp + 038h]
test edi, edi
fsub dword ptr [eax*4 + unk_c22914]
fmul st(0), st(3)
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c22914]
fstp dword ptr [esi]
je near ptr loc_6e5e78
movsx edx, word ptr [ecx + 2]
movsx eax, word ptr [ecx + 6]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c22918]
movsx edx, word ptr [ecx + 4]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c22918]
fmul st(0), st(2)
fld dword ptr [edx*4 + unk_c22918]
fsub dword ptr [eax*4 + unk_c22918]
fmul st(0), st(2)
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c22918]
fstp dword ptr [edi]
movsx edx, word ptr [ecx + 2]
movsx eax, word ptr [ecx + 6]
lea edx, [edx + edx*4]
lea eax, [eax + eax*4]
fld dword ptr [edx*4 + unk_c2291c]
movsx edx, word ptr [ecx + 4]
lea edx, [edx + edx*4]
fsub dword ptr [eax*4 + unk_c2291c]
fmul st(0), st(2)
fld dword ptr [edx*4 + unk_c2291c]
fsub dword ptr [eax*4 + unk_c2291c]
fmul st(0), st(2)
faddp st(1), st(0)
fadd dword ptr [eax*4 + unk_c2291c]
mov eax, dword ptr [esp + 03Ch]
fstp dword ptr [eax]
fstp st(0)
loc_6e5e40:
fstp st(0)
fld dword ptr [esi]
fsub dword ptr ds:[unk_858b44]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_6e5e5b
test byte ptr [ecx + 8], 4
jne short loc_6e5e6e
loc_6e5e5b:
fld dword ptr [esi]
fadd dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp short loc_6e5e7c
loc_6e5e6e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret
loc_6e5e78:
fstp st(0)
loc_6e5e7a:
fstp st(0)
loc_6e5e7c:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
