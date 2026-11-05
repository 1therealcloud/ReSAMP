.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCover11m_NumPointsE:byte
extern _ZN6CCover9m_aPointsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern fZero:byte
extern unk_858b48:byte
extern unk_858b90:byte
extern unk_85999c:byte
extern unk_859bbc:byte
extern unk_c197dc:byte
extern unk_c1a2cc:byte
public sub_6992b0
public loc_6992d8
public loc_6992f6
public loc_699310
public loc_699316
public loc_699339
public loc_699342
public loc_699351
public loc_699354
public loc_69935d
public loc_699368
public loc_6993c5
public loc_6993d2
public loc_6993f0
public loc_6993fb
public loc_699402
public loc_699409
public loc_699424
public loc_699460
public loc_6994c2
public loc_6994f4
public loc_6994f6
public loc_699527
public loc_699543
public loc_699551
public loc_69955a
.text segment byte public use32 'CODE'
sub_6992b0:
sub esp, 028h
fld dword ptr ds:[unk_85999c]
push ebp
mov ebp, dword ptr [esp + 030h]
push esi
push edi
mov edi, dword ptr [esp + 03Ch]
xor ecx, ecx
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov dword ptr [esp + 010h], ecx
mov esi, offset unk_c197dc
push ebx
loc_6992d8:
mov al, byte ptr [esi - 014h]
db 03Ah,0C1h ; cmp al, cl
jle short loc_6992f6
cmp al, 3
jg short loc_6992f6
cmp dword ptr [esi - 4], ecx
jne short loc_6992f6
mov eax, dword ptr ds:[_ZN6CCover11m_NumPointsE]
dec eax
mov byte ptr [esi - 014h], cl
mov dword ptr ds:[_ZN6CCover11m_NumPointsE], eax
loc_6992f6:
movsx eax, byte ptr [esi - 014h]
sub eax, ecx
je near ptr loc_6994f6
sub eax, 2
mov eax, dword ptr [esi]
je short loc_699339
cmp eax, ecx
sete al
db 03Ah,0C1h ; cmp al, cl
loc_699310:
je near ptr loc_6994f6
loc_699316:
mov bl, byte ptr [esi - 014h]
db 03Ah,0D9h ; cmp bl, cl
jle short loc_699368
cmp bl, 2
jle short loc_699342
cmp bl, 3
jne near ptr loc_6993c5
lea eax, [esi - 010h]
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 4]
jmp short loc_69935d
loc_699339:
cmp eax, ecx
je short loc_699316
cmp dword ptr [esi + 4], ecx
jmp short loc_699310
loc_699342:
mov eax, dword ptr [esi - 4]
mov edx, dword ptr [eax + 014h]
cmp edx, ecx
je short loc_699351
lea eax, [edx + 030h]
jmp short loc_699354
loc_699351:
add eax, 4
loc_699354:
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 4]
loc_69935d:
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
loc_699368:
cmp bl, 3
jne short loc_6993c5
fld dword ptr [edi]
movzx edx, byte ptr [esi - 012h]
fsub dword ptr [esi - 010h]
mov dword ptr [esp + 010h], edx
fld dword ptr [edi + 4]
fsub dword ptr [esi - 0Ch]
fld dword ptr [edi + 8]
fsub dword ptr [esi - 8]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859bbc]
fld st(0)
fsin
fchs
fxch st(1)
fcos
fstp dword ptr [esp + 030h]
fxch st(2)
fmul dword ptr [esp + 030h]
fxch st(2)
fmul st(0), st(3)
faddp st(2), st(0)
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_6994f6
loc_6993c5:
mov edx, dword ptr [ebp + 014h]
cmp edx, ecx
lea eax, [edx + 030h]
jne short loc_6993d2
lea eax, [ebp + 4]
loc_6993d2:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [edx + 030h]
jp short loc_6993fb
cmp edx, ecx
jne short loc_6993f0
lea eax, [ebp + 4]
loc_6993f0:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
fchs
jmp short loc_699409
loc_6993fb:
cmp edx, ecx
jne short loc_699402
lea eax, [ebp + 4]
loc_699402:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 028h]
loc_699409:
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp near ptr loc_6994f6
cmp edx, ecx
lea eax, [edx + 030h]
jne short loc_699424
lea eax, [ebp + 4]
loc_699424:
fld dword ptr [eax]
fsub dword ptr [esp + 020h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp near ptr loc_6994f6
cmp edx, ecx
lea eax, [edx + 030h]
jne short loc_699460
lea eax, [ebp + 4]
loc_699460:
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
mov al, byte ptr [esp + 044h]
db 03Ah,0C1h ; cmp al, cl
fsub dword ptr [edi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [edi]
fld dword ptr [esp + 024h]
fsub dword ptr [edi + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
jne short loc_6994c2
fstp st(0)
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6994f6
mov eax, dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
jmp short loc_6994f6
loc_6994c2:
fld dword ptr [esp + 010h]
fcomp st(2)
fnstsw ax
test ah, 5
jp short loc_6994f4
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858b90]
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6994f6
mov edx, dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 010h]
mov dword ptr [esp + 018h], edx
jmp short loc_6994f6
loc_6994f4:
fstp st(0)
loc_6994f6:
mov ebx, dword ptr [esp + 014h]
inc ebx
add esi, 01Ch
cmp esi, offset unk_c1a2cc
mov dword ptr [esp + 014h], ebx
jl near ptr loc_6992d8
mov edi, dword ptr [esp + 018h]
fstp st(0)
cmp edi, ecx
pop ebx
jl short loc_69955a
imul edi, edi, 01Ch
lea edi, [edi + _ZN6CCover9m_aPointsE]
xor eax, eax
lea edx, [edi + 014h]
loc_699527:
mov esi, dword ptr [edx]
cmp esi, ebp
je short loc_699551
cmp esi, ecx
je short loc_699543
inc eax
add edx, 4
cmp eax, 2
jl short loc_699527
mov eax, edi
pop edi
pop esi
pop ebp
add esp, 028h
ret
loc_699543:
lea eax, [edi + eax*4 + 014h]
push eax
mov ecx, ebp
mov dword ptr [eax], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_699551:
mov eax, edi
pop edi
pop esi
pop ebp
add esp, 028h
ret
loc_69955a:
pop edi
pop esi
xor eax, eax
pop ebp
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
