.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
public _FrameSyncHierarchyLTMRecurse
public loc_80985f
public loc_80988a
public loc_8098a6
.text segment byte public use32 'CODE'
_FrameSyncHierarchyLTMRecurse:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_8098a6
push ebx
push edi
mov edi, dword ptr [esp + 014h]
loc_80985f:
xor ebx, ebx
mov bl, byte ptr [esi + 3]
or ebx, edi
test bl, 4
je short loc_80988a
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
loc_80988a:
mov eax, dword ptr [esi + 098h]
push ebx
push eax
call near ptr _FrameSyncHierarchyLTMRecurse
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_80985f
pop edi
pop ebx
loc_8098a6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
