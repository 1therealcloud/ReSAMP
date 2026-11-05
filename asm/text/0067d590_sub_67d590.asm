.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_4b8cc0:near
extern unk_858c84:byte
public sub_67d590
public loc_67d5fe
public loc_67d601
public loc_67d670
public loc_67d6e3
public loc_67d6f8
public loc_67d706
public loc_67d718
public loc_67d729
public loc_67d74d
public loc_67d762
public loc_67d770
public loc_67d782
public loc_67d78f
.text segment byte public use32 'CODE'
sub_67d590:
sub esp, 024h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 038h]
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
mov ebx, ecx
jne near ptr loc_67d78f
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 034h]
call near ptr sub_4b8cc0
cmp eax, 05Dh
je near ptr loc_67d78f
movsx ecx, word ptr [edi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov esi, dword ptr [eax + 02Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858c84]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_858c84]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 030h]
je short loc_67d5fe
add eax, 030h
jmp short loc_67d601
loc_67d5fe:
lea eax, [edi + 4]
loc_67d601:
mov ecx, dword ptr [esi + 8]
fxch st(1)
fadd dword ptr [eax]
push 0
push 0
push 1
fstp dword ptr [esp + 01Ch]
push 0
push 1
fadd dword ptr [eax + 4]
push 1
push 0
push 03E800000h
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 050h]
sub esp, 0Ch
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
mov edx, esp
mov dword ptr [edx], eax
fadd dword ptr [ecx + 030h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [edx + 4], ecx
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
setne cl
mov byte ptr [ebx + 022h], cl
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_67d670
lea eax, [edi + 4]
loc_67d670:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], edx
lea edx, [esp + 01Ch]
push edx
mov dword ptr [esp + 01Ch], eax
push ecx
lea eax, [esp + 030h]
push eax
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 03F400000h
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
fld dword ptr [esp + 030h]
mov eax, dword ptr [edi + 014h]
fld dword ptr [esp + 02Ch]
add esp, 0Ch
test eax, eax
je short loc_67d6e3
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [edi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [edi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_67d6f8
loc_67d6e3:
mov edx, dword ptr [esp + 020h]
fstp st(0)
mov eax, dword ptr [esp + 024h]
fstp st(0)
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], edx
mov dword ptr [edi + 0Ch], eax
loc_67d6f8:
xor eax, eax
cmp word ptr [esi], ax
jle short loc_67d718
xor ecx, ecx
mov edx, 03E99999Ah
loc_67d706:
mov ebp, dword ptr [esi + 8]
mov dword ptr [ecx + ebp*1 + 0Ch], edx
movsx ebp, word ptr [esi]
inc eax
add ecx, 014h
cmp eax, ebp
jl short loc_67d706
loc_67d718:
mov edx, dword ptr [edi]
push 0
mov ecx, edi
call dword ptr [edx + 034h]
test al, al
je short loc_67d729
mov byte ptr [ebx + 021h], 1
loc_67d729:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_67d74d
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 038h], edx
jmp short loc_67d762
loc_67d74d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [edi + 4], eax
mov dword ptr [edi + 8], ecx
mov dword ptr [edi + 0Ch], edx
loc_67d762:
xor eax, eax
cmp word ptr [esi], ax
jle short loc_67d782
xor ecx, ecx
mov edx, 03EB33333h
loc_67d770:
mov edi, dword ptr [esi + 8]
mov dword ptr [edi + ecx*1 + 0Ch], edx
movsx edi, word ptr [esi]
inc eax
add ecx, 014h
cmp eax, edi
jl short loc_67d770
loc_67d782:
mov al, byte ptr [ebx + 021h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 4
loc_67d78f:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
