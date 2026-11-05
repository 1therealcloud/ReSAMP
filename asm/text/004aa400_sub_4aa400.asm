.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
public sub_4aa400
.text segment byte public use32 'CODE'
sub_4aa400:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov ebx, ecx
mov ecx, dword ptr [eax + 018h]
push edi
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edx, dword ptr [esp + 018h]
mov edi, eax
push edx
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add esp, 010h
shl esi, 6
pop edi
add eax, esi
pop esi
mov dword ptr [ebx + 0Ch], eax
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
