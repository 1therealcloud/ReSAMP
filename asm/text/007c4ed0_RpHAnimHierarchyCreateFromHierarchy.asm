.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimHierarchyCreate:near
public _RpHAnimHierarchyCreateFromHierarchy
public loc_7c4efc
public loc_7c4f3c
.text segment byte public use32 'CODE'
_RpHAnimHierarchyCreateFromHierarchy:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push ecx
push edx
mov eax, dword ptr [esi + 4]
push 0
push 0
push eax
call near ptr _RpHAnimHierarchyCreate
mov ecx, dword ptr [eax + 4]
add esp, 014h
xor edx, edx
test ecx, ecx
jle short loc_7c4f3c
push ebx
xor ecx, ecx
push ebp
loc_7c4efc:
mov ebx, dword ptr [eax + 010h]
inc edx
mov dword ptr [ecx + ebx*1 + 0Ch], 0
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ebx + ecx*1 + 8]
mov dword ptr [ecx + ebp*1 + 8], ebx
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ebx + ecx*1 + 4]
mov dword ptr [ecx + ebp*1 + 4], ebx
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 010h]
mov ebx, dword ptr [ecx + ebx*1]
mov dword ptr [ecx + ebp*1], ebx
mov ebx, dword ptr [eax + 4]
add ecx, 010h
cmp edx, ebx
jl short loc_7c4efc
pop ebp
pop ebx
loc_7c4f3c:
pop esi
ret
db 090h,090h
.text ends
end
