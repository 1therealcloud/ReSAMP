.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix6DetachEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_5dfdf0:near
extern _minusPi:byte
extern _twoPi:byte
extern sub_411a80:near
extern unk_858c4c:byte
extern unk_858fe4:byte
extern unk_86c2fc:byte
public _ZN4CPed19PositionAttachedPedEv
public loc_5dfeb1
public loc_5dfec9
public loc_5dfef0
public loc_5dff72
public loc_5dff7e
public loc_5dff88
public loc_5dff8c
public loc_5dffc8
public loc_5dffdb
public loc_5dfff6
public loc_5e0013
public loc_5e0019
public loc_5e002e
public loc_5e0072
public loc_5e009e
public loc_5e00d7
.text segment byte public use32 'CODE'
_ZN4CPed19PositionAttachedPedEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5dfdf0
push eax
mov dword ptr fs:[0], esp
sub esp, 0B0h
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0FCh]
xor ebx, ebx
cmp edi, ebx
je near ptr loc_5e00d7
mov dword ptr [esp + 060h], ebx
mov dword ptr [esp + 064h], ebx
mov dword ptr [esp + 0C4h], ebx
mov dword ptr [esp + 0B4h], ebx
mov dword ptr [esp + 0B8h], ebx
cmp word ptr [edi + 022h], 0220h
mov byte ptr [esp + 0C4h], 1
jne short loc_5dfeb1
mov ecx, dword ptr [edi + 069Ch]
cmp ecx, ebx
je short loc_5dfeb1
fld dword ptr [esi + 0774h]
fcomp dword ptr ds:[unk_86c2fc]
fnstsw ax
test ah, 5
jp short loc_5dfeb1
push ebx
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 028h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
lea ecx, [esp + 020h]
call near ptr _ZN7CMatrix6DetachEv
lea eax, [esi + 076Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
fld dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858c4c]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 01Ch]
jmp short loc_5dfef0
loc_5dfeb1:
cmp dword ptr [edi + 014h], ebx
jne short loc_5dfec9
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5dfec9:
mov edi, dword ptr [edi + 014h]
push edi
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrixaSERKS_
lea edx, [esi + 076Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
loc_5dfef0:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 070h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 064h]
fadd dword ptr [eax + 8]
add esp, 0Ch
fld dword ptr [esp + 054h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 050h]
fadd dword ptr [eax]
mov eax, dword ptr [esi + 0598h]
cmp eax, ebx
fstp dword ptr [esp + 050h]
fstp dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 030h]
fchs
fld dword ptr [esp + 034h]
fpatan
fstp dword ptr [esp + 010h]
je near ptr loc_5e002e
cmp eax, 1
je near ptr loc_5e002e
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], eax
movzx eax, word ptr [esi + 0778h]
dec eax
je short loc_5dff7e
dec eax
je short loc_5dff72
dec eax
jne short loc_5dff8c
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_858fe4]
jmp short loc_5dff88
loc_5dff72:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[_Pi]
jmp short loc_5dff88
loc_5dff7e:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858fe4]
loc_5dff88:
fstp dword ptr [esp + 0Ch]
loc_5dff8c:
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esi + 0558h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esi + 0558h]
fsub dword ptr [esp + 014h]
add esp, 8
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_5dffc8
fsub dword ptr ds:[_twoPi]
jmp short loc_5dffdb
loc_5dffc8:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_5dffdb
fadd dword ptr ds:[_twoPi]
loc_5dffdb:
fcom dword ptr [esi + 077Ch]
fnstsw ax
test ah, 041h
jne short loc_5dfff6
fstp st(0)
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 077Ch]
jmp short loc_5e0013
loc_5dfff6:
fld dword ptr [esi + 077Ch]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5e0019
fld dword ptr [esp + 0Ch]
fsub dword ptr [esi + 077Ch]
loc_5e0013:
fstp dword ptr [esi + 0558h]
loc_5e0019:
mov eax, dword ptr [esi + 0558h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esi + 0558h]
add esp, 4
loc_5e002e:
fld dword ptr [esi + 0558h]
push ecx
fsub dword ptr [esp + 014h]
lea ecx, [esp + 078h]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateZEf
lea ecx, [esp + 074h]
push ecx
lea ecx, [esp + 024h]
call near ptr sub_411a80
lea edx, [esp + 020h]
push edx
mov ecx, esi
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
mov ecx, dword ptr [esi + 0FCh]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
je short loc_5e0072
cmp al, 4
jne short loc_5e009e
loc_5e0072:
lea eax, [ecx + 044h]
mov edi, dword ptr [eax]
lea edx, [esi + 044h]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
add ecx, 050h
mov eax, dword ptr [ecx]
lea edx, [esi + 050h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
loc_5e009e:
mov eax, dword ptr [esi + 046Ch]
or eax, 1
lea ecx, [esp + 074h]
mov dword ptr [esi + 0568h], ebx
mov dword ptr [esi + 046Ch], eax
mov byte ptr [esp + 0C4h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 020h]
mov dword ptr [esp + 0C4h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5e00d7:
mov ecx, dword ptr [esp + 0BCh]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0BCh
ret
db 090h
.text ends
end
