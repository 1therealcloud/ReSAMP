.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern fMinusOne:byte
extern fZero:byte
public _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
.text segment byte public use32 'CODE'
_ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [esi + 0Ch]
mov eax, 03F800000h
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], eax
xor eax, eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [esp + 0Ch]
push edi
lea edi, [esi + 010h]
or edx, 020003h
mov dword ptr [esi + 0Ch], edx
mov ecx, dword ptr [eax]
mov dword ptr [esi + 030h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 034h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 038h], eax
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax]
mov dword ptr [edi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr [eax + 8]
push edi
push edi
mov dword ptr [esi + 018h], eax
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esi + 018h]
fmul dword ptr ds:[fZero]
fld st(0)
fld dword ptr [esi + 014h]
fmul dword ptr ds:[fMinusOne]
fsubp st(1), st(0)
fst dword ptr [esi]
fld dword ptr [edi]
fmul dword ptr ds:[fMinusOne]
fsub st(0), st(2)
fst dword ptr [esi + 4]
fld dword ptr [esi + 014h]
fmul dword ptr ds:[fZero]
fld dword ptr [edi]
fmul dword ptr ds:[fZero]
fsubp st(1), st(0)
fst dword ptr [esi + 8]
fld st(1)
fmul dword ptr [esi + 018h]
fld st(1)
fmul dword ptr [esi + 014h]
fsubp st(1), st(0)
fstp dword ptr [esi + 020h]
fmul dword ptr [edi]
fld st(2)
fmul dword ptr [esi + 018h]
fsubp st(1), st(0)
push esi
fstp dword ptr [esi + 024h]
fxch st(1)
fmul dword ptr [esi + 014h]
fxch st(1)
fmul dword ptr [edi]
fsubp st(1), st(0)
fstp dword ptr [esi + 028h]
fstp st(0)
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 0Ch
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
