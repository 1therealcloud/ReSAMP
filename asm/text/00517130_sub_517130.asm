.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern unk_b6fe8c:byte
extern unk_b6fe90:byte
extern unk_b6fe94:byte
public sub_517130
public loc_517151
public loc_517154
public loc_5171a0
public loc_5171c4
public loc_5171e3
public loc_517209
public loc_51722d
public loc_517255
.text segment byte public use32 'CODE'
sub_517130:
mov ecx, dword ptr [ecx + 021Ch]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr [ecx + 014h]
sub esp, 0Ch
test edx, edx
je short loc_517151
lea ecx, [edx + 030h]
jmp short loc_517154
loc_517151:
add ecx, 4
loc_517154:
mov edx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [ecx]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr ds:[unk_b6fe8c]
mov edx, dword ptr [esp + 020h]
mov dword ptr [edx], ecx
mov ecx, dword ptr ds:[unk_b6fe90]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr ds:[unk_b6fe94]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
push edi
je short loc_5171a0
add ecx, 020h
mov esi, ecx
mov edx, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
jmp short loc_5171c4
loc_5171a0:
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], 0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 03F800000h
mov esi, dword ptr [esp + 010h]
loc_5171c4:
mov edi, dword ptr [esp + 028h]
mov dword ptr [edi], edx
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], esi
mov edx, dword ptr [eax]
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_5171e3
mov esi, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
jmp short loc_517209
loc_5171e3:
fld dword ptr [edx + 010h]
mov dword ptr [esp + 010h], 0
fcos
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 8]
fld dword ptr [edx + 010h]
mov esi, dword ptr [esp + 8]
fsin
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
loc_517209:
mov edi, dword ptr [esp + 02Ch]
mov dword ptr [edi], esi
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_51722d
add edx, 010h
mov esi, edx
mov edx, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
jmp short loc_517255
loc_51722d:
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 010h], 0
fsin
mov esi, dword ptr [esp + 010h]
fchs
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fld dword ptr [ecx + 010h]
fcos
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
loc_517255:
mov edi, dword ptr [esp + 030h]
mov dword ptr [edi], edx
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edi + 8], esi
mov edx, dword ptr [eax]
add edx, 044h
mov edi, dword ptr [edx]
mov esi, ecx
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
push 0FFh
fld dword ptr [ecx]
mov ecx, dword ptr [esp + 03Ch]
fld st(0)
push 0
fmul st(0), st(1)
push 0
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
fstp dword ptr [ecx]
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 048h]
add edx, 050h
mov edi, dword ptr [edx]
mov esi, ecx
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
mov ecx, dword ptr [esp + 04Ch]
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
fstp dword ptr [ecx]
mov eax, dword ptr [eax]
movsx edx, word ptr [eax + 022h]
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [edx + 024h]
lea edx, [esp + 014h]
mov dword ptr [esp + 024h], ecx
push edx
mov ecx, eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov ecx, dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
pop edi
pop esi
add esp, 0Ch
ret 030h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
