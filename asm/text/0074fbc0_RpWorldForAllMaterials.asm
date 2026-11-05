.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldForAllMaterials
public loc_74fbdd
public loc_74fbf7
.text segment byte public use32 'CODE'
_RpWorldForAllMaterials:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor esi, esi
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 014h], eax
jle short loc_74fbf7
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_74fbdd:
mov eax, dword ptr [edi + 010h]
push ebx
mov eax, dword ptr [eax + esi*4]
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74fbf7
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jl short loc_74fbdd
loc_74fbf7:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
