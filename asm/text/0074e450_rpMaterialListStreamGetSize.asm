.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMaterialStreamGetSize:near
public __rpMaterialListStreamGetSize
public loc_74e468
public loc_74e476
public loc_74e485
public loc_74e486
public loc_74e49c
public loc_74e4a5
.text segment byte public use32 'CODE'
__rpMaterialListStreamGetSize:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor esi, esi
mov eax, dword ptr [edi + 4]
test eax, eax
lea ebx, [eax*4 + 010h]
jle short loc_74e4a5
push ebp
loc_74e468:
test esi, esi
mov ecx, esi
je short loc_74e485
mov eax, dword ptr [edi]
mov edx, dword ptr [eax + esi*4]
lea eax, [eax + esi*4]
loc_74e476:
mov ebp, dword ptr [eax - 4]
sub eax, 4
dec ecx
cmp ebp, edx
je short loc_74e486
test ecx, ecx
jne short loc_74e476
loc_74e485:
dec ecx
loc_74e486:
test ecx, ecx
jge short loc_74e49c
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx + esi*4]
push edx
call near ptr _RpMaterialStreamGetSize
add esp, 4
lea ebx, [ebx + eax*1 + 0Ch]
loc_74e49c:
mov eax, dword ptr [edi + 4]
inc esi
cmp esi, eax
jl short loc_74e468
pop ebp
loc_74e4a5:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
