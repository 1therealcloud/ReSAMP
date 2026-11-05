.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10FxSphere_cC2Ev:near
extern sub_4aa030:near
extern unk_a9af08:byte
extern unk_a9af0c:byte
public _ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h
public loc_4a9517
public loc_4a9554
public loc_4a9563
public loc_4a95b7
.text segment byte public use32 'CODE'
_ZN11FxManager_c12ShouldCreateEP12FxSystemBP_cP11RwMatrixTagS3_h:
sub esp, 018h
mov al, byte ptr [esp + 028h]
test al, al
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
je short loc_4a9517
mov al, 1
add esp, 018h
ret 010h
loc_4a9517:
push ebp
mov ebp, dword ptr [esp + 020h]
mov eax, dword ptr [ebp + 020h]
test eax, eax
je near ptr loc_4a95b7
mov eax, dword ptr ds:[unk_a9af08]
push ebx
mov ebx, dword ptr [eax*4 + unk_a9af0c]
inc eax
mov dword ptr ds:[unk_a9af08], eax
mov eax, dword ptr [esp + 02Ch]
test eax, eax
push edi
jne short loc_4a9554
push esi
mov esi, dword ptr [esp + 030h]
mov ecx, 010h
mov edi, ebx
rep movsd
pop esi
jmp short loc_4a9563
loc_4a9554:
push eax
mov eax, dword ptr [esp + 030h]
push eax
push ebx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4a9563:
lea ecx, [esp + 010h]
call near ptr _ZN10FxSphere_cC2Ev
mov ecx, dword ptr [ebp + 020h]
push ebx
push 1
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [ebp + 020h]
mov ecx, dword ptr [eax + 0Ch]
mov edi, dword ptr ds:[unk_a9af08]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
lea edx, [esp + 010h]
dec edi
push edx
add ecx, 034h
mov dword ptr ds:[unk_a9af08], edi
call near ptr sub_4aa030
test eax, eax
pop edi
pop ebx
jne short loc_4a95b7
xor al, al
pop ebp
add esp, 018h
ret 010h
loc_4a95b7:
mov al, 1
pop ebp
add esp, 018h
ret 010h
.text ends
end
