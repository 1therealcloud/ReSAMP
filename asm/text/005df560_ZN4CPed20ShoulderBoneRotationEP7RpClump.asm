.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _Z6InvertRK7CMatrix:near
extern _ZN7CMatrix20ConvertToEulerAnglesERfS0_S0_i:near
extern _ZN7CMatrix22ConvertFromEulerAnglesEfffi:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZmlRK7CMatrixS1_:near
extern _eh_handler_5df560:near
extern unk_858b8c:byte
extern unk_8d21e0:byte
public _ZN4CPed20ShoulderBoneRotationEP7RpClump
public loc_5df69c
public loc_5df819
.text segment byte public use32 'CODE'
_ZN4CPed20ShoulderBoneRotationEP7RpClump:
push -1
push offset _eh_handler_5df560
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 012Ch
mov eax, dword ptr [esp + 013Ch]
push ebx
push ebp
push esi
push edi
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebp, eax
push 012Eh
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ebx, eax
push 020h
shl esi, 6
push ebp
add ebx, esi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
add esp, 01Ch
mov esi, eax
mov ecx, 010h
mov edi, ebx
push 0
rep movsd
push ebx
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
push 01Fh
push ebp
mov dword ptr [esp + 014Ch], 0
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 0Ch
shl esi, 6
add eax, esi
push 0
push eax
lea ecx, [esp + 0B4h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
lea ecx, [esp + 0ACh]
push ecx
lea edx, [esp + 0F8h]
push edx
mov byte ptr [esp + 014Ch], 1
call near ptr _Z6InvertRK7CMatrix
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 0100h]
push ecx
lea edx, [esp + 074h]
push edx
mov byte ptr [esp + 0158h], 2
call near ptr _ZmlRK7CMatrixS1_
add esp, 014h
push eax
lea ecx, [esp + 020h]
mov byte ptr [esp + 0148h], 3
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 064h]
mov byte ptr [esp + 0144h], 2
call near ptr _ZN7CMatrixD2Ev
push 015h
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix20ConvertToEulerAnglesERfS0_S0_i
mov al, byte ptr ds:[unk_8d21e0]
test al, al
je short loc_5df69c
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
loc_5df69c:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 010h]
push 015h
push eax
push ecx
push edx
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix22ConvertFromEulerAnglesEfffi
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 0B0h]
push ecx
lea edx, [esp + 06Ch]
push edx
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
mov byte ptr [esp + 0148h], 4
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 064h]
mov byte ptr [esp + 0144h], 2
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 01Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
push 012Dh
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ebx, eax
push 016h
shl esi, 6
push ebp
add ebx, esi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
add esp, 018h
mov esi, eax
mov ecx, 010h
mov edi, ebx
push 0
rep movsd
push ebx
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
push 015h
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 0Ch
shl esi, 6
add eax, esi
push 0
push eax
lea ecx, [esp + 0B4h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
lea eax, [esp + 0ACh]
push eax
lea ecx, [esp + 068h]
push ecx
call near ptr _Z6InvertRK7CMatrix
add esp, 8
push eax
lea ecx, [esp + 0F8h]
mov byte ptr [esp + 0148h], 5
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 064h]
mov byte ptr [esp + 0144h], 2
call near ptr _ZN7CMatrixD2Ev
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 0F8h]
push eax
lea ecx, [esp + 06Ch]
push ecx
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
lea ecx, [esp + 020h]
mov byte ptr [esp + 0148h], 6
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 064h]
mov byte ptr [esp + 0144h], 2
call near ptr _ZN7CMatrixD2Ev
push 015h
lea edx, [esp + 018h]
push edx
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix20ConvertToEulerAnglesERfS0_S0_i
mov al, byte ptr ds:[unk_8d21e0]
test al, al
pop edi
pop esi
pop ebp
pop ebx
je short loc_5df819
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[unk_858b8c]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
loc_5df819:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push 015h
push edx
push eax
push ecx
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix22ConvertFromEulerAnglesEfffi
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 0A0h]
push eax
lea ecx, [esp + 05Ch]
push ecx
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
lea ecx, [esp + 010h]
mov byte ptr [esp + 0138h], 7
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 054h]
mov byte ptr [esp + 0134h], 2
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 0E4h]
mov byte ptr [esp + 0134h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 09Ch]
mov byte ptr [esp + 0134h], 0
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 0134h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 012Ch]
mov dword ptr fs:[0], ecx
add esp, 0138h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
