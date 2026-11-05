.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
public _sub_5FD8F0
public loc_5fd910
public loc_5fd926
.text segment byte public use32 'CODE'
_sub_5FD8F0:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
lea esi, [eax + 010h]
mov ecx, 010h
mov edi, ebx
rep movsd
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_5fd926
mov edi, edi
loc_5fd910:
push 2
lea eax, [esi + 010h]
push eax
push ebx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
add esp, 0Ch
test esi, esi
jne short loc_5fd910
loc_5fd926:
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
