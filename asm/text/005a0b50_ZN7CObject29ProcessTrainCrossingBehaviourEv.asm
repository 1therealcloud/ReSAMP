.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTrain16FindNearestTrainE7CVectorb:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf:near
extern _ZN9CPathFind20SetLinksBridgeLightsEffffb:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern __CIacos:near
extern _miTraincross1:byte
extern fZero:byte
extern unk_858b4c:byte
extern unk_858bb0:byte
extern unk_858ccc:byte
extern unk_866fc8:byte
public _ZN7CObject29ProcessTrainCrossingBehaviourEv
public loc_5a0b79
public loc_5a0b7c
public loc_5a0bc6
public loc_5a0bd2
public loc_5a0bd5
public loc_5a0c08
public loc_5a0c42
public loc_5a0c49
public loc_5a0c60
public loc_5a0c63
public loc_5a0c65
public loc_5a0cbd
public loc_5a0d07
public loc_5a0d11
public loc_5a0d26
public loc_5a0d2e
public loc_5a0d30
public loc_5a0d65
public loc_5a0d6d
public loc_5a0d7a
.text segment byte public use32 'CODE'
_ZN7CObject29ProcessTrainCrossingBehaviourEv:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
sub esp, 010h
push ebx
push esi
xor eax, eax
mov esi, ecx
mov al, byte ptr [esi + 020h]
push edi
add eax, edx
test al, 010h
jne near ptr loc_5a0cbd
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5a0b79
add eax, 030h
jmp short loc_5a0b7c
loc_5a0b79:
lea eax, [esi + 4]
loc_5a0b7c:
mov edx, dword ptr [eax]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CTrain16FindNearestTrainE7CVectorb
mov ecx, dword ptr [esi + 0140h]
mov edx, ecx
shr edx, 0Bh
and ecx, 0FFFFF7FFh
add esp, 010h
and dl, 1
test eax, eax
mov dword ptr [esi + 0140h], ecx
je short loc_5a0c08
mov edi, dword ptr [esi + 014h]
test edi, edi
lea ebx, [edi + 030h]
jne short loc_5a0bc6
lea ebx, [esi + 4]
loc_5a0bc6:
mov edi, dword ptr [eax + 014h]
test edi, edi
je short loc_5a0bd2
lea eax, [edi + 030h]
jmp short loc_5a0bd5
loc_5a0bd2:
add eax, 4
loc_5a0bd5:
fld dword ptr [eax]
fsub dword ptr [ebx]
fld dword ptr [eax + 4]
fsub dword ptr [ebx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 5
jp short loc_5a0c08
or ecx, 0800h
mov dword ptr [esi + 0140h], ecx
loc_5a0c08:
movsx ecx, word ptr [esi + 022h]
movzx eax, word ptr ds:[_miTraincross1]
cmp ecx, eax
jne near ptr loc_5a0cbd
test dl, dl
mov eax, dword ptr [esi + 0140h]
je short loc_5a0c49
test ah, 8
jne near ptr loc_5a0cbd
mov eax, dword ptr [esi + 0170h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5a0c42
lea eax, [ecx + 030h]
push 0
jmp short loc_5a0c65
loc_5a0c42:
add eax, 4
push 0
jmp short loc_5a0c65
loc_5a0c49:
test ah, 8
je short loc_5a0cbd
mov eax, dword ptr [esi + 0170h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5a0c60
lea eax, [ecx + 030h]
jmp short loc_5a0c63
loc_5a0c60:
add eax, 4
loc_5a0c63:
push 1
loc_5a0c65:
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858ccc]
sub esp, 010h
mov dword ptr [esp + 024h], ecx
mov ecx, offset ThePaths
fstp dword ptr [esp + 0Ch]
mov dword ptr [esp + 02Ch], eax
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_858ccc]
fstp dword ptr [esp]
call near ptr _ZN9CPathFind20SetLinksBridgeLightsEffffb
loc_5a0cbd:
movsx ecx, word ptr [esi + 022h]
movzx edx, word ptr ds:[_miTraincross1]
cmp ecx, edx
je near ptr loc_5a0d7a
mov edi, dword ptr [esi + 014h]
fld dword ptr [edi + 028h]
call near ptr __CIacos
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 0140h]
fmul dword ptr ds:[unk_858b4c]
test ah, 8
je short loc_5a0d11
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5a0d07
fstp dword ptr [esp + 0Ch]
jmp short loc_5a0d30
loc_5a0d07:
mov dword ptr [esp + 0Ch], 0
jmp short loc_5a0d2e
loc_5a0d11:
faddp st(1), st(0)
fcom dword ptr ds:[unk_866fc8]
fnstsw ax
test ah, 5
jp short loc_5a0d26
fstp dword ptr [esp + 0Ch]
jmp short loc_5a0d30
loc_5a0d26:
mov dword ptr [esp + 0Ch], 03FACE9CCh
loc_5a0d2e:
fstp st(0)
loc_5a0d30:
mov eax, dword ptr [esp + 0Ch]
push eax
push edi
call near ptr _ZN7CObject25SetMatrixForTrainCrossingEP7CMatrixf
mov eax, dword ptr [esi + 018h]
add esp, 8
test eax, eax
je short loc_5a0d6d
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5a0d65
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
mov ecx, esi
pop edi
pop esi
pop ebx
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_5a0d65:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5a0d6d:
mov ecx, esi
pop edi
pop esi
pop ebx
add esp, 010h
jmp near ptr _ZN7CEntity13UpdateRwFrameEv
loc_5a0d7a:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
