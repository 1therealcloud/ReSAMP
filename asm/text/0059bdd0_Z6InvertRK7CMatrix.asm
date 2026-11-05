.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _Z6InvertRK7CMatrixRS_:near
public _Z6InvertRK7CMatrix
public loc_59be25
.text segment byte public use32 'CODE'
_Z6InvertRK7CMatrix:
sub esp, 04Ch
mov ecx, dword ptr [esp + 054h]
push ebx
push ebp
push esi
push edi
lea eax, [esp + 014h]
xor ebp, ebp
push eax
push ecx
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 05Ch], ebp
mov dword ptr [esp + 060h], ebp
call near ptr _Z6InvertRK7CMatrixRS_
mov ebx, dword ptr [esp + 068h]
mov esi, eax
mov eax, dword ptr [esp + 060h]
add esp, 8
cmp eax, ebp
mov ecx, 010h
mov edi, ebx
mov dword ptr [ebx + 040h], ebp
mov dword ptr [ebx + 044h], ebp
rep movsd
je short loc_59be25
mov eax, dword ptr [esp + 054h]
cmp eax, ebp
je short loc_59be25
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_59be25:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
add esp, 04Ch
ret
db 090h
.text ends
end
