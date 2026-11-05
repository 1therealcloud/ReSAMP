.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable9SetMatrixERK7CMatrix:near
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix6DetachEv:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CReplay4ModeE:byte
extern _eh_handler_5df910:near
extern sub_411a80:near
extern unk_858cc8:byte
extern unk_858cdc:byte
extern unk_858fe4:byte
public _ZN4CPed19SetPedPositionInCarEv
public loc_5df997
public loc_5df9c5
public loc_5df9e6
public loc_5dfa04
public loc_5dfa10
public loc_5dfa20
public loc_5dfa24
public loc_5dfa4e
public loc_5dfa78
public loc_5dfa80
public loc_5dfa9c
public loc_5dfad6
public loc_5dfb1d
public loc_5dfbc6
public loc_5dfbc9
public loc_5dfc10
public loc_5dfc2d
public loc_5dfc30
public loc_5dfc69
public loc_5dfc6c
public loc_5dfc7e
public loc_5dfc81
public loc_5dfc87
public loc_5dfcc4
.text segment byte public use32 'CODE'
_ZN4CPed19SetPedPositionInCarEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5df910
push eax
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
mov dword ptr fs:[0], esp
sub esp, 0B8h
cmp al, 1
push esi
mov esi, ecx
je near ptr loc_5dfcc4
mov eax, dword ptr [esi + 058Ch]
movsx ecx, word ptr [eax + 022h]
mov eax, dword ptr [eax + 014h]
push edi
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push eax
lea ecx, [esp + 070h]
call near ptr _ZN7CMatrixC2ERKS_
mov dword ptr [esp + 0C8h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
mov ecx, dword ptr [esi + 058Ch]
cmp esi, dword ptr [ecx + 0460h]
mov byte ptr [esp + 0C8h], 1
jne short loc_5df9e6
cmp dword ptr [edi + 03Ch], 5
mov edi, dword ptr [edi + 05Ch]
je short loc_5df997
add edi, 030h
loc_5df997:
mov edx, dword ptr [edi]
mov dword ptr [esp + 8], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [esp + 0Ch], eax
mov edx, dword ptr [edi + 8]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [ecx + 0590h]
cmp eax, 5
je short loc_5df9c5
cmp eax, 9
je short loc_5df9c5
fld dword ptr [esp + 8]
fchs
fstp dword ptr [esp + 8]
loc_5df9c5:
cmp dword ptr [ecx + 0594h], 0Ah
jne short loc_5dfa24
fld dword ptr [ecx + 0814h]
fabs
fmul dword ptr ds:[unk_858cdc]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_5dfa24
loc_5df9e6:
cmp esi, dword ptr [ecx + 0464h]
jne short loc_5dfa4e
cmp dword ptr [ecx + 0590h], 9
je near ptr loc_5dfa80
cmp dword ptr [ecx + 0594h], 2
je short loc_5dfa80
loc_5dfa04:
cmp dword ptr [edi + 03Ch], 5
mov edi, dword ptr [edi + 05Ch]
je short loc_5dfa10
add edi, 030h
loc_5dfa10:
mov eax, dword ptr [edi]
mov dword ptr [esp + 8], eax
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [edi + 8]
loc_5dfa20:
mov dword ptr [esp + 010h], eax
loc_5dfa24:
cmp dword ptr [ecx + 0590h], 9
pop edi
jne short loc_5dfa9c
call near ptr _ZN5CBike19CalculateLeanMatrixEv
mov ecx, dword ptr [esi + 058Ch]
add ecx, 05CCh
push ecx
lea ecx, [esp + 06Ch]
call near ptr _ZN7CMatrixaSERKS_
jmp near ptr loc_5dfb1d
loc_5dfa4e:
cmp esi, dword ptr [ecx + 0468h]
jne short loc_5dfa78
mov eax, dword ptr [edi + 05Ch]
add eax, 03Ch
mov edx, dword ptr [eax]
mov dword ptr [esp + 8], edx
fld dword ptr [esp + 8]
mov edx, dword ptr [eax + 4]
fchs
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 8]
jmp short loc_5dfa20
loc_5dfa78:
cmp esi, dword ptr [ecx + 046Ch]
jne short loc_5dfa04
loc_5dfa80:
mov edx, dword ptr [edi + 05Ch]
add edx, 03Ch
mov eax, dword ptr [edx]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 0Ch], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 010h], edx
jmp short loc_5dfa24
loc_5dfa9c:
cmp word ptr [ecx + 022h], 0214h
jne short loc_5dfb1d
mov ecx, dword ptr [ecx + 064Ch]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_5dfad6
add ecx, 010h
push 0
push ecx
lea ecx, [esp + 028h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov edx, dword ptr [esp + 058h]
lea ecx, [esp + 020h]
mov dword ptr [esp + 010h], edx
call near ptr _ZN7CMatrix6DetachEv
loc_5dfad6:
fld dword ptr [esp + 010h]
push ecx
fchs
lea ecx, [esp + 024h]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN7CMatrix12SetTranslateEfff
mov eax, dword ptr [esi + 058Ch]
mov ecx, dword ptr [eax + 094Ch]
push ecx
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix7RotateYEf
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 010h]
lea edx, [esp + 020h]
push edx
lea ecx, [esp + 06Ch]
fstp dword ptr [esp + 05Ch]
call near ptr sub_411a80
loc_5dfb1d:
lea eax, [esp + 4]
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 0B8h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 0A4h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
fadd dword ptr [esp + 020h]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
fstp dword ptr [esp + 0A4h]
add esp, 0Ch
fld dword ptr [esp + 09Ch]
lea ecx, [esp + 020h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 0A0h]
call near ptr _ZN7CMatrix8SetUnityEv
mov eax, dword ptr [esi + 058Ch]
mov ecx, dword ptr [eax + 0384h]
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 065h
jne near ptr loc_5dfc69
cmp esi, dword ptr [eax + 0468h]
jne short loc_5dfc10
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5dfbc6
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fchs
fxch st(1)
fpatan
jmp short loc_5dfbc9
loc_5dfbc6:
fld dword ptr [eax + 010h]
loc_5dfbc9:
fsub dword ptr ds:[unk_858fe4]
push 0
push 0
push 0
lea ecx, [esp + 02Ch]
fstp dword ptr [esi + 0558h]
call near ptr _ZN7CMatrix12SetTranslateEfff
push 0BFC90FDBh
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix7RotateZEf
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_858cc8]
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 06Ch]
fstp dword ptr [esp + 058h]
call near ptr sub_411a80
jmp short loc_5dfc87
loc_5dfc10:
cmp esi, dword ptr [eax + 046Ch]
mov ecx, dword ptr [eax + 014h]
jne short loc_5dfc6c
test ecx, ecx
je short loc_5dfc2d
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fchs
fxch st(1)
fpatan
jmp short loc_5dfc30
loc_5dfc2d:
fld dword ptr [eax + 010h]
loc_5dfc30:
fadd dword ptr ds:[unk_858fe4]
push 0
push 0
push 0
lea ecx, [esp + 02Ch]
fstp dword ptr [esi + 0558h]
call near ptr _ZN7CMatrix12SetTranslateEfff
push 03FC90FDBh
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix7RotateZEf
lea ecx, [esp + 020h]
push ecx
lea ecx, [esp + 06Ch]
call near ptr sub_411a80
jmp short loc_5dfc87
loc_5dfc69:
mov ecx, dword ptr [eax + 014h]
loc_5dfc6c:
test ecx, ecx
je short loc_5dfc7e
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fchs
fxch st(1)
fpatan
jmp short loc_5dfc81
loc_5dfc7e:
fld dword ptr [eax + 010h]
loc_5dfc81:
fstp dword ptr [esi + 0558h]
loc_5dfc87:
mov edx, dword ptr [esi + 0558h]
lea eax, [esp + 068h]
push eax
mov ecx, esi
mov dword ptr [esi + 055Ch], edx
call near ptr _ZN10CPlaceable9SetMatrixERK7CMatrix
lea ecx, [esp + 020h]
mov byte ptr [esp + 0C4h], 0
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 068h]
mov dword ptr [esp + 0C4h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5dfcc4:
mov ecx, dword ptr [esp + 0BCh]
pop esi
mov dword ptr fs:[0], ecx
add esp, 0C4h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
