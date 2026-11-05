.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatrixInvertGeneric:near
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public _Z14RwMatrixInvertP11RwMatrixTagPKS_
public loc_7f20a3
public loc_7f213f
.text segment byte public use32 'CODE'
_Z14RwMatrixInvertP11RwMatrixTagPKS_:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c979bc]
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [edx + ecx*1 + 4]
mov eax, dword ptr [esi + 0Ch]
and ecx, eax
test ecx, 020000h
je short loc_7f20a3
mov eax, dword ptr [esp + 8]
push edi
mov ecx, 010h
mov edi, eax
rep movsd
pop edi
pop esi
ret
loc_7f20a3:
and eax, 3
cmp al, 3
jne near ptr loc_7f213f
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
mov dword ptr [eax], edx
mov ecx, dword ptr [esi + 010h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esi + 020h]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [esi + 014h]
mov dword ptr [eax + 014h], edx
mov ecx, dword ptr [esi + 024h]
mov dword ptr [eax + 018h], ecx
mov edx, dword ptr [esi + 8]
mov dword ptr [eax + 020h], edx
mov ecx, dword ptr [esi + 018h]
mov dword ptr [eax + 024h], ecx
mov edx, dword ptr [esi + 028h]
mov dword ptr [eax + 028h], edx
fld dword ptr [esi + 034h]
fmul dword ptr [esi + 4]
fld dword ptr [esi + 030h]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [esi + 038h]
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 030h]
fld dword ptr [esi + 030h]
fmul dword ptr [esi + 010h]
fld dword ptr [esi + 034h]
fmul dword ptr [esi + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 038h]
fmul dword ptr [esi + 018h]
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 034h]
fld dword ptr [esi + 020h]
fmul dword ptr [esi + 030h]
fld dword ptr [esi + 034h]
fmul dword ptr [esi + 024h]
faddp st(1), st(0)
fld dword ptr [esi + 028h]
fmul dword ptr [esi + 038h]
faddp st(1), st(0)
mov dword ptr [eax + 0Ch], 3
pop esi
fchs
fstp dword ptr [eax + 038h]
ret
loc_7f213f:
push esi
mov esi, dword ptr [esp + 0Ch]
push esi
call near ptr _MatrixInvertGeneric
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
