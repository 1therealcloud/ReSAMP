.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern g_fxMan:byte
extern sub_4aa930:near
extern sub_4aa9a0:near
public _sub_4AAA40
public loc_4aaa96
public loc_4aaaa1
public loc_4aaac7
.text segment byte public use32 'CODE'
_sub_4AAA40:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov eax, 0497423F0h
mov dword ptr [ebx + 010h], eax
mov dword ptr [ebx + 8], eax
mov dword ptr [ebx], eax
mov eax, 0C97423F0h
push ebx
push offset sub_4aa9a0
mov esi, ecx
mov dword ptr [ebx + 014h], eax
mov dword ptr [ebx + 0Ch], eax
mov dword ptr [ebx + 4], eax
call near ptr sub_4aa930
test eax, eax
jne short loc_4aaac7
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebp, eax
mov eax, dword ptr [esi + 0Ch]
add esi, 010h
test eax, eax
jne short loc_4aaa96
push edi
mov ecx, 010h
mov edi, ebp
rep movsd
pop edi
jmp short loc_4aaaa1
loc_4aaa96:
push eax
push esi
push ebp
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4aaaa1:
fld dword ptr [ebp + 030h]
push ebp
fst dword ptr [ebx + 4]
mov ecx, offset g_fxMan
fstp dword ptr [ebx]
fld dword ptr [ebp + 034h]
fst dword ptr [ebx + 0Ch]
fstp dword ptr [ebx + 8]
fld dword ptr [ebp + 038h]
fst dword ptr [ebx + 014h]
fstp dword ptr [ebx + 010h]
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop ebp
loc_4aaac7:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h
.text ends
end
