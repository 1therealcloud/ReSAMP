.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
extern ?processPed@CTaskSimpleStandStill@@UAE_NPAVCPed@@@Z:near
extern CTask_86EADC__constructor:near
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_696940:near
extern fZero:byte
extern sub_6955d0:near
extern sub_6962a0:near
public CTaskComplexFollowLeaderInFormation__m28
public loc_69696e
public loc_696a01
public loc_696a04
public loc_696a14
public loc_696a17
public loc_696aa7
public loc_696aa9
public loc_696ac1
public loc_696b19
public loc_696b1c
public loc_696b28
public loc_696b2b
public loc_696ba7
public loc_696bae
public loc_696be3
public loc_696c18
public loc_696c31
public loc_696c40
public loc_696c43
public loc_696c53
public loc_696c56
public loc_696c8f
public loc_696c9b
public loc_696c9d
public loc_696c9e
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderInFormation__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_696940
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
mov ebp, dword ptr [esi + 8]
jne short loc_69696e
xor ebp, ebp
jmp near ptr loc_696c9e
loc_69696e:
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 010h]
cmp eax, 02C5h
je near ptr loc_696c9e
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push edi
je near ptr loc_696be3
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_696be3
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 038Bh
mov ecx, dword ptr [esi + 8]
jne near ptr loc_696ac1
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax + 058Ch]
movsx eax, word ptr [edx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 024h]
mov eax, edx
push eax
mov dword ptr [esp + 014h], edx
call near ptr sub_6955d0
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_696c9d
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_696a01
add ecx, 030h
jmp short loc_696a04
loc_696a01:
lea ecx, [eax + 4]
loc_696a04:
mov edi, dword ptr [esp + 050h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_696a14
add eax, 030h
jmp short loc_696a17
loc_696a14:
lea eax, [edi + 4]
loc_696a17:
push ecx
push eax
lea ecx, [esp + 01Ch]
call near ptr CVector__OperatorMinus
mov ecx, dword ptr [esi + 024h]
mov dword ptr [esp + 050h], ecx
lea ecx, [esp + 014h]
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_696c9d
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_696c9d
push 041000000h
push 0
push 0
push 0
lea ecx, [esp + 030h]
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
push edi
lea ecx, [esp + 024h]
mov dword ptr [esp + 04Ch], 8
call near ptr ?processPed@CTaskSimpleStandStill@@UAE_NPAVCPed@@@Z
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov byte ptr [esp + 048h], 0Fh
je short loc_696aa7
push 07D0h
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp short loc_696aa9
loc_696aa7:
xor eax, eax
loc_696aa9:
lea ecx, [esp + 020h]
mov ebp, eax
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr ??1CTaskSimpleStandStill@@UAE@XZ
jmp near ptr loc_696c9d
loc_696ac1:
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne near ptr loc_696c9d
mov ebx, dword ptr [esp + 050h]
push ebx
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
jne near ptr loc_696c9d
mov eax, dword ptr [esi + 010h]
mov edi, dword ptr [eax + 058Ch]
movsx ecx, word ptr [edi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov ecx, edx
fld dword ptr [edx + 024h]
fld dword ptr [ecx + 024h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fstp st(0)
je short loc_696b19
add ecx, 030h
jmp short loc_696b1c
loc_696b19:
lea ecx, [eax + 4]
loc_696b1c:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_696b28
add eax, 030h
jmp short loc_696b2b
loc_696b28:
lea eax, [ebx + 4]
loc_696b2b:
push ecx
push eax
lea ecx, [esp + 01Ch]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 014h]
call near ptr CVector__MagnitudeSqr
fcom dword ptr [esp + 050h]
fnstsw ax
test ah, 5
jp short loc_696bae
mov dl, byte ptr [edi + 0484h]
fstp st(0)
cmp dl, byte ptr [edi + 0488h]
jae near ptr loc_696c9d
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 0
push ebx
call dword ptr [eax + 018h]
test al, al
je near ptr loc_696c9d
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov dword ptr [esp + 048h], 013h
je short loc_696ba7
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp near ptr loc_696c9b
loc_696ba7:
xor eax, eax
jmp near ptr loc_696c9b
loc_696bae:
fld dword ptr [esi + 024h]
fld st(0)
fmul st(0), st(1)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_696c9d
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 0
push ebx
call dword ptr [eax + 018h]
test al, al
je near ptr loc_696c9d
push ebx
jmp near ptr loc_696c8f
loc_696be3:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 8]
cmp eax, 02BCh
mov eax, dword ptr [ecx]
jne short loc_696c18
mov edi, dword ptr [esp + 050h]
push 0
push 0
push edi
call dword ptr [eax + 018h]
test al, al
je near ptr loc_696c9d
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
jmp near ptr loc_696c9b
loc_696c18:
call dword ptr [eax + 010h]
cmp eax, 0CAh
je short loc_696c31
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_696c9d
loc_696c31:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_696c40
add ecx, 030h
jmp short loc_696c43
loc_696c40:
lea ecx, [eax + 4]
loc_696c43:
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_696c53
add eax, 030h
jmp short loc_696c56
loc_696c53:
lea eax, [edx + 4]
loc_696c56:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [esi + 024h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_696c9d
push edx
loc_696c8f:
mov ecx, esi
push 038Bh
call near ptr sub_6962a0
loc_696c9b:
mov ebp, eax
loc_696c9d:
pop edi
loc_696c9e:
mov ecx, dword ptr [esp + 03Ch]
pop esi
mov eax, ebp
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
