.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CLList__add:near
extern sub_5526a0:near
public _ZN13CQuadTreeNode14GetAllMatchingERK5CRectR18CPtrListSingleLink
public loc_5528d2
public loc_5528e5
public loc_5528f0
public loc_552912
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNode14GetAllMatchingERK5CRectR18CPtrListSingleLink:
push ecx
push ebx
push ebp
mov ebx, ecx
push esi
mov esi, dword ptr [ebx + 010h]
test esi, esi
push edi
mov dword ptr [esp + 010h], ebx
je short loc_5528e5
loc_5528d2:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esp + 01Ch]
push eax
call near ptr _CLList__add
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_5528d2
loc_5528e5:
mov ebp, dword ptr [esp + 018h]
xor esi, esi
add ebx, 014h
mov edi, edi
loc_5528f0:
mov edi, dword ptr [ebx]
test edi, edi
je short loc_552912
mov ecx, dword ptr [esp + 010h]
push esi
push ebp
call near ptr sub_5526a0
test al, al
je short loc_552912
mov ecx, dword ptr [esp + 01Ch]
push ecx
push ebp
mov ecx, edi
call near ptr _ZN13CQuadTreeNode14GetAllMatchingERK5CRectR18CPtrListSingleLink
loc_552912:
inc esi
add ebx, 4
cmp esi, 4
jl short loc_5528f0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
