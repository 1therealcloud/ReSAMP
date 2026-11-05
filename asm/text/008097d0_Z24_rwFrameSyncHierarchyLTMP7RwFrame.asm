.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FrameSyncHierarchyLTMRecurse:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
public _Z24_rwFrameSyncHierarchyLTMP7RwFrame
public loc_8097f2
public loc_8097fd
public loc_809828
public loc_809847
.text segment byte public use32 'CODE'
_Z24_rwFrameSyncHierarchyLTMP7RwFrame:
push ebp
mov ebp, dword ptr [esp + 8]
xor eax, eax
push esi
mov al, byte ptr [ebp + 3]
test al, 4
mov dword ptr [esp + 0Ch], eax
je short loc_8097f2
push edi
lea esi, [ebp + 010h]
lea edi, [ebp + 050h]
mov ecx, 010h
rep movsd
pop edi
loc_8097f2:
mov esi, dword ptr [ebp + 098h]
test esi, esi
je short loc_809847
push ebx
loc_8097fd:
xor ebx, ebx
mov bl, byte ptr [esi + 3]
or ebx, eax
test bl, 4
je short loc_809828
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 010h]
add eax, 050h
lea edx, [esi + 050h]
push eax
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
mov al, byte ptr [esi + 3]
add esp, 0Ch
and al, 0FBh
mov byte ptr [esi + 3], al
loc_809828:
mov eax, dword ptr [esi + 098h]
push ebx
push eax
call near ptr _FrameSyncHierarchyLTMRecurse
mov esi, dword ptr [esi + 09Ch]
mov eax, dword ptr [esp + 018h]
add esp, 8
test esi, esi
jne short loc_8097fd
pop ebx
loc_809847:
and al, 0FAh
pop esi
mov byte ptr [ebp + 3], al
pop ebp
ret
db 090h
.text ends
end
