.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwBBoxAddPoint:near
extern _RwBBoxInitialize:near
public __rpWorldFindBBox
public loc_74efbc
public loc_74efd6
public loc_74efe0
public loc_74eff7
public loc_74f004
.text segment byte public use32 'CODE'
__rpWorldFindBBox:
mov eax, dword ptr [esp + 4]
sub esp, 0100h
push ebx
mov ebx, dword ptr [esp + 010Ch]
push ebp
push esi
mov esi, dword ptr [eax + 01Ch]
push edi
xor edi, edi
xor ebp, ebp
loc_74efbc:
cmp dword ptr [esi], 0
jge short loc_74eff7
test ebp, ebp
jne short loc_74efd6
lea ecx, [esi + 06Ch]
push ecx
push ebx
call near ptr _RwBBoxInitialize
mov ebp, 1
jmp short loc_74efe0
loc_74efd6:
lea edx, [esi + 06Ch]
push edx
push ebx
call near ptr _RwBBoxAddPoint
loc_74efe0:
add esp, 8
add esi, 060h
push esi
push ebx
call near ptr _RwBBoxAddPoint
mov esi, dword ptr [esp + edi*4 + 018h]
add esp, 8
dec edi
jmp short loc_74f004
loc_74eff7:
mov eax, esi
mov esi, dword ptr [esi + 8]
inc edi
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + edi*4 + 010h], eax
loc_74f004:
test edi, edi
jge short loc_74efbc
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
