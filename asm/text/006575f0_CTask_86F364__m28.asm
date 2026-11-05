.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern dotProduct:near
extern sub_655290:near
extern unk_86c938:byte
extern unk_86f15c:byte
extern unk_86f160:byte
public CTask_86F364__m28
public loc_65762e
public loc_65764a
public loc_657692
public loc_6576a4
public loc_6576a7
public loc_657718
public loc_65773c
.text segment byte public use32 'CODE'
CTask_86F364__m28:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
push edi
je near ptr loc_657718
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0389h
jne short loc_65764a
mov al, byte ptr [esi + 02Ch]
test al, al
je short loc_65764a
mov al, byte ptr [esi + 02Dh]
test al, al
je short loc_65762e
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], ecx
mov byte ptr [esi + 02Dh], 0
loc_65762e:
mov eax, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 028h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, eax
cmp edi, edx
sbb al, al
inc al
test al, al
jne near ptr loc_657718
loc_65764a:
mov eax, dword ptr [ebx + 047Ch]
mov ecx, dword ptr [eax + 0274h]
cmp ecx, dword ptr ds:[unk_86c938]
jg near ptr loc_657718
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
je near ptr loc_65773c
mov edi, dword ptr [esi + 01Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_657692
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_657692:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov edi, dword ptr [edi + 014h]
je short loc_6576a4
lea eax, [ecx + 030h]
jmp short loc_6576a7
loc_6576a4:
add eax, 4
loc_6576a7:
fld dword ptr [esi + 030h]
fsub dword ptr [eax]
fld dword ptr [esi + 034h]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 038h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86f15c]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_657718
fld dword ptr [edi + 018h]
fmul dword ptr [esi + 044h]
fld dword ptr [edi + 014h]
fmul dword ptr [esi + 040h]
faddp st(1), st(0)
fld dword ptr [esi + 03Ch]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86f160]
fnstsw ax
test ah, 5
jnp short loc_657718
lea ecx, [esi + 048h]
push edi
push ecx
call near ptr dotProduct
fcomp dword ptr ds:[unk_86f160]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_65773c
loc_657718:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebx
call dword ptr [edx + 018h]
test al, al
je short loc_65773c
push ebx
push 0CBh
mov ecx, esi
call near ptr sub_655290
pop edi
pop esi
pop ebx
ret 4
loc_65773c:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
