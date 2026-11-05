.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrixaSERKS_:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZmlRK7CMatrixRK7CVector:near
extern unk_858c20:byte
public sub_546db0
public loc_546e64
public loc_546e79
public loc_546ea8
public loc_546eb0
.text segment byte public use32 'CODE'
sub_546db0:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 020h]
mov eax, dword ptr [ebx + 014h]
push esi
push edi
lea ecx, [esp + 030h]
push ecx
push eax
lea edx, [esp + 020h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c20]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fld st(0)
fmul dword ptr [ebx + 044h]
lea edi, [ebx + 044h]
fld st(1)
mov esi, dword ptr [esp + 038h]
fmul dword ptr [edi + 4]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
fstp dword ptr [esp + 028h]
fxch st(1)
push esi
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 030h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 024h]
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [ebx + 014h]
add esp, 010h
push ecx
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrixaSERKS_
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_546e64
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 034h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 038h], eax
jmp short loc_546e79
loc_546e64:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], eax
loc_546e79:
mov edx, dword ptr [edi]
lea ecx, [esi + 044h]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 018h]
test eax, eax
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
je short loc_546eb0
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_546ea8
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_546eb0
loc_546ea8:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_546eb0:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
pop edi
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
