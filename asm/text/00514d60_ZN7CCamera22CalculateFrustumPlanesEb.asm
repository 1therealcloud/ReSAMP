.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_:near
extern _ZN5CDraw7ms_fFOVE:byte
extern unk_8631d8:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CCamera22CalculateFrustumPlanesEb
public loc_514ea2
public loc_514ea5
public loc_514ee9
public loc_514eec
public loc_514f30
public loc_514f33
public loc_514f77
public loc_514f7a
public loc_514fa0
public loc_514fd8
public loc_514fdb
public loc_51501f
public loc_515022
public loc_515066
public loc_515069
public loc_5150ad
public loc_5150b0
.text segment byte public use32 'CODE'
_ZN7CCamera22CalculateFrustumPlanesEb:
sub esp, 018h
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
push esi
fmul dword ptr ds:[unk_8631d8]
mov esi, ecx
mov dword ptr [esp + 018h], 0
push edi
fld st(0)
fcos
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
fsin
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [esp + 014h]
lea eax, [esi + 0B24h]
mov ecx, eax
mov dword ptr [ecx], edx
push eax
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fchs
fst dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 020h]
fchs
mov dword ptr [ecx + 8], edx
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
lea ecx, [esi + 0B30h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
fild dword ptr ds:[unk_c17048]
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
fidiv dword ptr ds:[unk_c17044]
lea ecx, [esi + 0B3Ch]
mov dword ptr [ecx], edx
mov dword ptr [esp + 018h], 0
fst dword ptr [esp + 010h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
fchs
fst dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
fld st(1)
fchs
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
lea ecx, [esi + 0B48h]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esp + 028h]
test cl, cl
jne near ptr loc_514fa0
lea eax, [esi + 0974h]
push eax
lea edi, [esi + 0B54h]
push 4
push edi
call near ptr _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 014h]
add esp, 010h
test eax, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
je short loc_514ea2
add eax, 030h
jmp short loc_514ea5
loc_514ea2:
lea eax, [esi + 4]
loc_514ea5:
fld dword ptr [esp + 018h]
lea ecx, [esi + 0B60h]
fmul dword ptr [eax + 4]
mov edx, dword ptr [ecx]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fmul dword ptr [eax]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], eax
faddp st(1), st(0)
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esi + 0BB4h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_514ee9
add eax, 030h
jmp short loc_514eec
loc_514ee9:
lea eax, [esi + 4]
loc_514eec:
fld dword ptr [esp + 018h]
lea edx, [esi + 0B6Ch]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
faddp st(1), st(0)
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esi + 0BB8h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_514f30
add eax, 030h
jmp short loc_514f33
loc_514f30:
lea eax, [esi + 4]
loc_514f33:
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
lea eax, [esi + 0B78h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
faddp st(1), st(0)
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esi + 0BBCh]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 018h], edx
je short loc_514f77
add eax, 030h
jmp short loc_514f7a
loc_514f77:
lea eax, [esi + 4]
loc_514f7a:
fld dword ptr [esp + 018h]
pop edi
fmul dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esi + 0BC0h]
pop esi
add esp, 018h
ret 4
loc_514fa0:
lea ecx, [esi + 0974h]
push ecx
lea edi, [esi + 0B84h]
push 4
push edi
call near ptr _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_
mov eax, dword ptr [edi + 4]
mov edx, dword ptr [edi]
mov ecx, dword ptr [edi + 8]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 014h]
add esp, 010h
test eax, eax
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 01Ch], ecx
je short loc_514fd8
add eax, 030h
jmp short loc_514fdb
loc_514fd8:
lea eax, [esi + 4]
loc_514fdb:
fld dword ptr [esp + 018h]
lea edx, [esi + 0B90h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
faddp st(1), st(0)
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esi + 0BC4h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_51501f
add eax, 030h
jmp short loc_515022
loc_51501f:
lea eax, [esi + 4]
loc_515022:
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [eax]
lea eax, [esi + 0B9Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
faddp st(1), st(0)
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esi + 0BC8h]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 018h], edx
je short loc_515066
add eax, 030h
jmp short loc_515069
loc_515066:
lea eax, [esi + 4]
loc_515069:
fld dword ptr [esp + 018h]
lea ecx, [esi + 0BA8h]
fmul dword ptr [eax + 4]
mov edx, dword ptr [ecx]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fmul dword ptr [eax]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], eax
faddp st(1), st(0)
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esi + 0BCCh]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5150ad
add eax, 030h
jmp short loc_5150b0
loc_5150ad:
lea eax, [esi + 4]
loc_5150b0:
fld dword ptr [esp + 018h]
pop edi
fmul dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esi + 0BD0h]
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
