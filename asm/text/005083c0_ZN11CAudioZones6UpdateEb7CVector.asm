.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern g_blendDist_:byte
extern unk_858c48:byte
extern unk_b6dc6c:byte
extern unk_b6dc94:byte
extern unk_b6dcbc:byte
extern unk_b6dcc0:byte
extern unk_b6dcc4:byte
extern unk_b6dcc8:byte
extern unk_b6dcdc:byte
extern unk_b6ebbc:byte
extern unk_b6ebfc:byte
extern unk_b6ec00:byte
extern unk_b6ec04:byte
public _ZN11CAudioZones6UpdateEb7CVector
public loc_50841b
public loc_508460
public loc_5084a8
public loc_5084b6
public loc_5084d1
public loc_50859c
public loc_50866b
public loc_50873a
public loc_508806
public loc_50881d
public loc_508830
public loc_5088fb
public loc_50890d
public loc_508911
.text segment byte public use32 'CODE'
_ZN11CAudioZones6UpdateEb7CVector:
mov al, byte ptr [esp + 4]
test al, al
jne short loc_50841b
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 0Fh
cmp al, 6
je short loc_50841b
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_b6ebfc]
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_b6ec00]
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_b6ec04]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jnp near ptr loc_508911
loc_50841b:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[unk_b6dcc8]
mov dword ptr ds:[unk_b6ebfc], ecx
xor esi, esi
xor ebp, ebp
xor ecx, ecx
test edi, edi
mov dword ptr ds:[unk_b6ec00], edx
mov dword ptr ds:[unk_b6ec04], eax
mov dword ptr ds:[unk_b6dcc0], esi
mov dword ptr ds:[unk_b6dcbc], ebp
mov bl, 1
jle short loc_5084b6
mov edx, offset unk_b6ebbc
nop
loc_508460:
test byte ptr [edx - 0Ah], bl
je short loc_5084a8
fld dword ptr [esp + 018h]
fsub dword ptr [edx - 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [edx - 4]
fld dword ptr [esp + 020h]
fsub dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jp short loc_5084a8
cmp esi, 0Ah
jge short loc_5084a8
mov dword ptr [esi*4 + unk_b6dc94], ecx
inc esi
loc_5084a8:
inc ecx
add edx, 01Ch
cmp ecx, edi
jl short loc_508460
mov dword ptr ds:[unk_b6dcc0], esi
loc_5084b6:
mov edi, dword ptr ds:[unk_b6dcc4]
xor esi, esi
cmp edi, 4
jl near ptr loc_50881d
mov edx, 3
mov ecx, offset unk_b6dcdc
loc_5084d1:
test byte ptr [ecx - 2], bl
je near ptr loc_50859c
movsx eax, word ptr [ecx]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_50859c
movsx eax, word ptr [ecx + 6]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_50859c
movsx eax, word ptr [ecx + 2]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_50859c
movsx eax, word ptr [ecx + 8]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_50859c
movsx eax, word ptr [ecx + 4]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_50859c
movsx eax, word ptr [ecx + 0Ah]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_50859c
cmp ebp, 0Ah
jge short loc_50859c
mov dword ptr [ebp*4 + unk_b6dc6c], esi
inc ebp
loc_50859c:
test byte ptr [ecx + 016h], bl
je near ptr loc_50866b
movsx eax, word ptr [ecx + 018h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_50866b
movsx eax, word ptr [ecx + 01Eh]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_50866b
movsx eax, word ptr [ecx + 01Ah]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_50866b
movsx eax, word ptr [ecx + 020h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_50866b
movsx eax, word ptr [ecx + 01Ch]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_50866b
movsx eax, word ptr [ecx + 022h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_50866b
cmp ebp, 0Ah
jge short loc_50866b
lea eax, [edx - 2]
mov dword ptr [ebp*4 + unk_b6dc6c], eax
inc ebp
loc_50866b:
test byte ptr [ecx + 02Eh], bl
je near ptr loc_50873a
movsx eax, word ptr [ecx + 030h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_50873a
movsx eax, word ptr [ecx + 036h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_50873a
movsx eax, word ptr [ecx + 032h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_50873a
movsx eax, word ptr [ecx + 038h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_50873a
movsx eax, word ptr [ecx + 034h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_50873a
movsx eax, word ptr [ecx + 03Ah]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_50873a
cmp ebp, 0Ah
jge short loc_50873a
lea eax, [edx - 1]
mov dword ptr [ebp*4 + unk_b6dc6c], eax
inc ebp
loc_50873a:
test byte ptr [ecx + 046h], bl
je near ptr loc_508806
movsx eax, word ptr [ecx + 048h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_508806
movsx eax, word ptr [ecx + 04Eh]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_508806
movsx eax, word ptr [ecx + 04Ah]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_508806
movsx eax, word ptr [ecx + 050h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_508806
movsx eax, word ptr [ecx + 04Ch]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_508806
movsx eax, word ptr [ecx + 052h]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_508806
cmp ebp, 0Ah
jge short loc_508806
mov dword ptr [ebp*4 + unk_b6dc6c], edx
inc ebp
loc_508806:
add edx, 4
add esi, 4
add ecx, 060h
cmp edx, edi
jl near ptr loc_5084d1
mov dword ptr ds:[unk_b6dcbc], ebp
loc_50881d:
cmp esi, edi
jge near ptr loc_50890d
lea ecx, [esi + esi*2]
lea ecx, [ecx*8 + unk_b6dcdc]
nop
loc_508830:
test byte ptr [ecx - 2], bl
je near ptr loc_5088fb
movsx edx, word ptr [ecx]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp near ptr loc_5088fb
movsx eax, word ptr [ecx + 6]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_5088fb
movsx edx, word ptr [ecx + 2]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_5088fb
movsx eax, word ptr [ecx + 8]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_5088fb
movsx edx, word ptr [ecx + 4]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_5088fb
movsx eax, word ptr [ecx + 0Ah]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_5088fb
cmp ebp, 0Ah
jge short loc_5088fb
mov dword ptr [ebp*4 + unk_b6dc6c], esi
inc ebp
loc_5088fb:
inc esi
add ecx, 018h
cmp esi, edi
jl near ptr loc_508830
mov dword ptr ds:[unk_b6dcbc], ebp
loc_50890d:
pop edi
pop esi
pop ebp
pop ebx
loc_508911:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
