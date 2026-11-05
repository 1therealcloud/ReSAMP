.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldForAllWorldSectors
public loc_74fc94
public loc_74fcab
public loc_74fcb8
public loc_74fcbc
.text segment byte public use32 'CODE'
_RpWorldForAllWorldSectors:
sub esp, 0100h
push ebx
mov ebx, dword ptr [esp + 010Ch]
push ebp
mov ebp, dword ptr [esp + 010Ch]
push esi
push edi
mov eax, dword ptr [ebp + 01Ch]
mov edi, dword ptr [esp + 011Ch]
xor esi, esi
loc_74fc94:
cmp dword ptr [eax], 0
jge short loc_74fcab
push edi
push eax
call ebx
add esp, 8
test eax, eax
je short loc_74fcbc
mov eax, dword ptr [esp + esi*4 + 010h]
dec esi
jmp short loc_74fcb8
loc_74fcab:
mov ecx, eax
mov eax, dword ptr [eax + 8]
inc esi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + esi*4 + 010h], ecx
loc_74fcb8:
test esi, esi
jge short loc_74fc94
loc_74fcbc:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
