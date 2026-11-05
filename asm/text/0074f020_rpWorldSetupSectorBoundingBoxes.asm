.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpWorldSetupSectorBoundingBoxes
public loc_74f04f
public loc_74f07d
public loc_74f0a6
.text segment byte public use32 'CODE'
__rpWorldSetupSectorBoundingBoxes:
mov eax, dword ptr [esp + 4]
sub esp, 0718h
mov ecx, 6
mov edx, dword ptr [eax + 01Ch]
push ebx
push ebp
push esi
push edi
lea esi, [eax + 050h]
lea edi, [esp + 010h]
xor ebx, ebx
rep movsd
lea eax, [esp + 0134h]
lea ebp, [esp + 0128h]
loc_74f04f:
mov ecx, dword ptr [edx]
lea esi, [esp + 010h]
test ecx, ecx
jge short loc_74f07d
lea edi, [edx + 048h]
mov edx, dword ptr [esp + ebx*4 + 028h]
mov ecx, 6
dec ebx
rep movsd
mov ecx, 6
mov esi, ebp
lea edi, [esp + 010h]
sub ebp, 018h
rep movsd
sub eax, 018h
jmp short loc_74f0a6
loc_74f07d:
mov ecx, dword ptr [edx + 0Ch]
inc ebx
fld dword ptr [edx + 014h]
add ebp, 018h
mov dword ptr [esp + ebx*4 + 028h], ecx
mov ecx, 6
mov edi, ebp
rep movsd
mov ecx, dword ptr [edx]
add eax, 018h
fstp dword ptr [eax + ecx*1]
fld dword ptr [edx + 010h]
mov edx, dword ptr [edx + 8]
fstp dword ptr [esp + ecx*1 + 010h]
loc_74f0a6:
test ebx, ebx
jge short loc_74f04f
mov eax, dword ptr [esp + 072Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0718h
ret
db 090h,090h,090h,090h
.text ends
end
