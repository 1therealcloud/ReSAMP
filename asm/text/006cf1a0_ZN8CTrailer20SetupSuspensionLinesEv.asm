.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SetupSuspensionLinesEv:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN7CEntity11GetColModelEv:near
extern fMinusOne:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_8d3464:byte
public _ZN8CTrailer20SetupSuspensionLinesEv
public loc_6cf1dd
public loc_6cf1fd
public loc_6cf210
public loc_6cf2f9
public loc_6cf368
public loc_6cf377
public loc_6cf379
public loc_6cf3a0
public loc_6cf3c2
public loc_6cf401
public loc_6cf416
public loc_6cf566
.text segment byte public use32 'CODE'
_ZN8CTrailer20SetupSuspensionLinesEv:
sub esp, 05Ch
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 0Ch], ecx
push ebp
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov ebp, dword ptr [eax + 02Ch]
mov dword ptr [esp + 0Ch], eax
cmp dword ptr [ebx + 09ECh], 0C47A0000h
jne short loc_6cf1dd
mov ecx, ebx
call near ptr _ZN11CAutomobile20SetupSuspensionLinesEv
pop ebp
pop ebx
add esp, 05Ch
ret
loc_6cf1dd:
mov eax, dword ptr [ebp + 010h]
push esi
push edi
xor edi, edi
cmp eax, edi
jne short loc_6cf1fd
push edi
push 0C0h
mov byte ptr [ebp + 6], 6
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [ebp + 010h], eax
loc_6cf1fd:
mov dword ptr [esp + 010h], edi
lea esi, [ebx + 0878h]
mov dword ptr [esp + 01Ch], 4
nop
loc_6cf210:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
push 0
lea edx, [esp + 024h]
push edx
push eax
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi - 040h], ecx
mov edx, dword ptr [ebx + 0384h]
fadd dword ptr [edx + 0B8h]
mov ecx, dword ptr [esp + 020h]
add esi, 4
fstp dword ptr [esp + 028h]
mov eax, dword ptr [ebp + 010h]
add eax, edi
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [ebx + 0384h]
fld dword ptr [eax + 0BCh]
fsub dword ptr [eax + 0B8h]
fld dword ptr [edx + 040h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [ebp + 010h]
lea ecx, [edi + eax*1 + 010h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [ebx + 0384h]
fld dword ptr [eax + 0B8h]
fsub dword ptr [eax + 0BCh]
fstp dword ptr [esi - 4]
mov eax, dword ptr [ebp + 010h]
fld dword ptr [eax + edi*1 + 8]
add eax, edi
fsub dword ptr [eax + 018h]
mov eax, dword ptr [esp + 010h]
inc eax
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esi + 0Ch]
add edi, 020h
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_6cf210
mov edx, dword ptr [ebp + 010h]
fld dword ptr [edx + 018h]
mov ecx, dword ptr [esp + 014h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_6cf2f9
mov edx, dword ptr [edx + 018h]
mov dword ptr [ecx + 8], edx
loc_6cf2f9:
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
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
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6cf368
fstp st(0)
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 0Ch]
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
loc_6cf368:
fcom dword ptr [ecx + 024h]
fnstsw ax
test ah, 041h
jne short loc_6cf377
fstp dword ptr [ecx + 024h]
jmp short loc_6cf379
loc_6cf377:
fstp st(0)
loc_6cf379:
mov eax, dword ptr [ebx + 0698h]
test eax, eax
je short loc_6cf401
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 02Ch]
rep movsd
mov esi, dword ptr [eax + 4]
test esi, esi
mov dword ptr [esp + 01Ch], eax
je short loc_6cf3c2
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6cf3a0:
push 2
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esp + 028h]
add esp, 0Ch
cmp esi, eax
je short loc_6cf3c2
test esi, esi
jne short loc_6cf3a0
loc_6cf3c2:
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 064h]
mov eax, dword ptr [esp + 060h]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 014h]
mov edx, ecx
mov dword ptr [esp + 028h], ecx
mov dword ptr [ebx + 09E8h], edx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 014h]
mov dword ptr [esp + 028h], eax
jmp short loc_6cf416
loc_6cf401:
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esp + 024h], eax
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 028h], edx
loc_6cf416:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 020h], eax
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [esp + 020h]
add eax, 080h
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], eax
mov edx, dword ptr [ebp + 010h]
mov eax, dword ptr [esp + 020h]
add edx, 090h
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 8], eax
fld dword ptr [esp + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [esp + 020h]
add eax, 0A0h
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 028h], eax
mov ecx, dword ptr [ebp + 010h]
add ecx, 0B0h
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [ebp + 010h]
fld dword ptr [eax + 084h]
mov ecx, dword ptr [ebx + 0384h]
fabs
fld dword ptr [eax + 024h]
mov edx, dword ptr [esp + 018h]
fadd dword ptr [eax + 4]
fabs
fmul dword ptr ds:[unk_858b8c]
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr [ecx + 0ACh]
fmul dword ptr ds:[unk_858b90]
fdivr st(0), st(1)
fsubr dword ptr ds:[fOne]
fmul dword ptr [ebx + 0878h]
fld dword ptr [edx + 040h]
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [eax + 8]
faddp st(1), st(0)
fst dword ptr [ebx + 0898h]
fstp dword ptr [ebx + 089Ch]
mov eax, dword ptr [ebp + 010h]
fld dword ptr [eax + 088h]
fld st(0)
fadd dword ptr [ebx + 0898h]
fld dword ptr ds:[fOne]
fsub st(0), st(3)
pop edi
fld dword ptr ds:[unk_8d3464]
mov ecx, 4
db 0DCh,0C0h ; fadd st(0), st(0)
pop esi
fdivp st(1), st(0)
fsubr dword ptr ds:[fOne]
fdivp st(1), st(0)
fsubr st(0), st(1)
fstp dword ptr [eax + 098h]
mov ebp, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 098h]
fstp st(0)
mov dword ptr [ebp + 0B8h], eax
fstp st(0)
lea eax, [ebx + 0838h]
loc_6cf566:
fld dword ptr [edx + 040h]
add eax, 4
dec ecx
fmul dword ptr ds:[unk_858b8c]
fsub dword ptr [ebx + 0898h]
fstp dword ptr [eax - 4]
jne short loc_6cf566
pop ebp
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
