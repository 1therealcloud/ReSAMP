.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel11m_aVerticesE:byte
extern _ZN11CWaterLevel18m_nNumOfWaterQuadsE:byte
extern _ZN11CWaterLevel8m_aQuadsE:byte
extern fZero:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_85a7d4:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f10c:byte
extern unk_b6f110:byte
extern unk_c22898:byte
extern unk_c2289c:byte
extern unk_c22912:byte
extern unk_c22914:byte
extern unk_c22918:byte
extern unk_c2291c:byte
extern unk_c22920:byte
extern unk_c22921:byte
public _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv
public loc_6e9d84
public loc_6e9d93
public loc_6e9d98
public loc_6e9e23
public loc_6e9e58
public loc_6e9e82
public loc_6e9e8a
public loc_6e9eb6
public loc_6e9ee0
public loc_6e9ee8
public loc_6e9fc5
public loc_6e9fd3
public loc_6ea126
public loc_6ea128
public loc_6ea181
public loc_6ea1c8
public loc_6ea200
public loc_6ea202
public loc_6ea210
public loc_6ea228
.text segment byte public use32 'CODE'
_ZN11CWaterLevel26FindNearestWaterAndItsFlowEv:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 020h
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6e9d84
mov ecx, offset unk_b6f02c
loc_6e9d84:
test eax, eax
mov ecx, dword ptr [ecx]
mov dword ptr [esp + 4], ecx
je short loc_6e9d93
add eax, 030h
jmp short loc_6e9d98
loc_6e9d93:
mov eax, offset unk_b6f02c
loc_6e9d98:
fld dword ptr [esp + 4]
mov edx, dword ptr [eax + 4]
fcomp dword ptr ds:[unk_859a90]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 018h], 04B189680h
mov dword ptr [esp + 014h], 04B189680h
mov dword ptr [esp + 01Ch], 0
fnstsw ax
test ah, 041h
jnp near ptr loc_6ea228
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 1
je near ptr loc_6ea228
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 041h
jnp near ptr loc_6ea228
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 1
je near ptr loc_6ea228
mov eax, dword ptr ds:[_ZN11CWaterLevel18m_nNumOfWaterQuadsE]
test eax, eax
jle near ptr loc_6ea210
push ebx
push ebp
push esi
push edi
mov edi, offset _ZN11CWaterLevel8m_aQuadsE
mov ebp, eax
loc_6e9e23:
movsx eax, word ptr [edi]
lea ebx, [eax + eax*4]
shl ebx, 2
movsx eax, word ptr [ebx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6e9e58
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
jmp short loc_6e9e8a
loc_6e9e58:
movsx eax, word ptr [edi + 2]
lea ecx, [eax + eax*4]
movsx edx, word ptr [ecx*4 + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6e9e82
fsubr dword ptr [esp + 014h]
jmp short loc_6e9e8a
loc_6e9e82:
fstp st(0)
fld dword ptr ds:[fZero]
loc_6e9e8a:
movsx eax, word ptr [ebx + unk_c22912]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6e9eb6
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
jmp short loc_6e9ee8
loc_6e9eb6:
movsx eax, word ptr [edi + 4]
lea ecx, [eax + eax*4]
movsx edx, word ptr [ecx*4 + unk_c22912]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6e9ee0
fsubr dword ptr [esp + 010h]
jmp short loc_6e9ee8
loc_6e9ee0:
fstp st(0)
fld dword ptr ds:[fZero]
loc_6e9ee8:
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_6e9fd3
fld dword ptr [ebx + unk_c22918]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6e9fc5
fld dword ptr [ebx + unk_c2291c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6e9fc5
movsx eax, word ptr [edi + 2]
lea ecx, [eax + eax*4]
shl ecx, 2
fld dword ptr [ecx + unk_c22918]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e9fc5
fld dword ptr [ecx + unk_c2291c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e9fc5
movsx eax, word ptr [edi + 4]
lea ecx, [eax + eax*4]
shl ecx, 2
fld dword ptr [ecx + unk_c22918]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e9fc5
fld dword ptr [ecx + unk_c2291c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e9fc5
movsx eax, word ptr [edi + 6]
lea ecx, [eax + eax*4]
shl ecx, 2
fld dword ptr [ecx + unk_c22918]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6e9fc5
fld dword ptr [ecx + unk_c2291c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6e9fd3
loc_6e9fc5:
mov eax, dword ptr [ebx + unk_c22914]
fst dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], eax
loc_6e9fd3:
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp near ptr loc_6ea200
fstp dword ptr [esp + 028h]
movsx eax, word ptr [edi + 2]
fld dword ptr [esp + 010h]
lea ecx, [eax + eax*4]
fsub dword ptr [esp + 018h]
shl ecx, 2
fld dword ptr [esp + 014h]
movsx edx, word ptr [ecx + unk_c22912]
fsub dword ptr [esp + 01Ch]
movsx eax, word ptr [ecx + _ZN11CWaterLevel11m_aVerticesE]
fld st(0)
fmul st(0), st(1)
fld st(2)
mov dword ptr [esp + 020h], edx
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
movsx eax, word ptr [edi + 4]
lea edx, [eax + eax*4]
fsubr dword ptr [esp + 010h]
shl edx, 2
fild dword ptr [esp + 020h]
movsx eax, word ptr [edx + unk_c22912]
fsubr dword ptr [esp + 014h]
mov dword ptr [esp + 020h], eax
movsx eax, word ptr [edx + _ZN11CWaterLevel11m_aVerticesE]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
movsx eax, word ptr [edi + 6]
lea esi, [eax + eax*4]
fsubr dword ptr [esp + 010h]
shl esi, 2
fild dword ptr [esp + 020h]
movsx eax, word ptr [esi + unk_c22912]
fsubr dword ptr [esp + 014h]
mov dword ptr [esp + 020h], eax
movsx eax, word ptr [esi + _ZN11CWaterLevel11m_aVerticesE]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fsubr dword ptr [esp + 010h]
fild dword ptr [esp + 020h]
fsubr dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_6ea126
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6ea126
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6ea128
movsx ecx, byte ptr [ebx + unk_c22920]
movsx edx, byte ptr [ebx + unk_c22921]
mov dword ptr [esp + 020h], ecx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c22898]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c2289c]
jmp near ptr loc_6ea202
loc_6ea126:
fstp st(0)
loc_6ea128:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_6ea181
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6ea181
movsx eax, byte ptr [ecx + unk_c22920]
movsx ecx, byte ptr [ecx + unk_c22921]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c22898]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c2289c]
jmp near ptr loc_6ea202
loc_6ea181:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_6ea1c8
movsx eax, byte ptr [edx + unk_c22920]
movsx ecx, byte ptr [edx + unk_c22921]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c22898]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c2289c]
jmp short loc_6ea202
loc_6ea1c8:
movsx edx, byte ptr [esi + unk_c22920]
movsx eax, byte ptr [esi + unk_c22921]
mov dword ptr [esp + 020h], edx
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c22898]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85a7d4]
fstp dword ptr ds:[unk_c2289c]
jmp short loc_6ea202
loc_6ea200:
fstp st(0)
loc_6ea202:
add edi, 0Ah
dec ebp
jne near ptr loc_6e9e23
pop edi
pop esi
pop ebp
pop ebx
loc_6ea210:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_b6f10c], ecx
mov dword ptr ds:[unk_b6f110], edx
add esp, 020h
ret
loc_6ea228:
mov dword ptr ds:[unk_b6f10c], 0
mov dword ptr ds:[unk_b6f110], 0
mov dword ptr ds:[unk_c2289c], 0
mov dword ptr ds:[unk_c22898], 0
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
