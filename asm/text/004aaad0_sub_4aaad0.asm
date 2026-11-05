.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern g_fxMan:byte
public sub_4aaad0
public loc_4aaae0
public loc_4aab05
public loc_4aab13
.text segment byte public use32 'CODE'
sub_4aaad0:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 074h]
test eax, eax
jne short loc_4aaae0
xor al, al
pop ebx
ret 4
loc_4aaae0:
push ebp
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebp, eax
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
jne short loc_4aab05
push edi
lea esi, [ebx + 010h]
mov ecx, 010h
mov edi, ebp
rep movsd
pop edi
jmp short loc_4aab13
loc_4aab05:
push eax
lea eax, [ebx + 010h]
push eax
push ebp
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4aab13:
mov ecx, dword ptr [ebx + 074h]
mov esi, dword ptr [esp + 010h]
push ebp
push 1
push ecx
push esi
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov edx, dword ptr [ebx + 074h]
mov eax, dword ptr [edx + 0Ch]
add esp, 010h
push ebp
mov ecx, offset g_fxMan
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop esi
pop ebp
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
