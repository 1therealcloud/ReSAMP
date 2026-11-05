.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
public __rpUVAnimCreateConsistantMatrices
public loc_7cbd8a
public loc_7cbd95
public loc_7cbdb0
public loc_7cbdb4
public loc_7cbdce
public loc_7cbde0
public loc_7cbdf2
.text segment byte public use32 'CODE'
__rpUVAnimCreateConsistantMatrices:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebx, ebx
loc_7cbd8a:
mov eax, dword ptr [esp + 014h]
xor esi, esi
xor ecx, ecx
lea edx, [eax + 8]
loc_7cbd95:
mov eax, dword ptr [edx]
test eax, eax
je short loc_7cbdb0
mov ebp, dword ptr [eax]
mov ebp, dword ptr [ebp + 014h]
cmp ebx, dword ptr [ebp + ecx*4 + 020h]
je short loc_7cbde0
mov ebp, dword ptr [eax + 02Ch]
inc ecx
cmp ecx, ebp
jb short loc_7cbdb4
xor ecx, ecx
loc_7cbdb0:
inc esi
add edx, 4
loc_7cbdb4:
cmp esi, 8
jb short loc_7cbd95
mov eax, dword ptr [edi]
test eax, eax
je short loc_7cbdce
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
mov dword ptr [edi], 0
loc_7cbdce:
inc ebx
add edi, 4
cmp ebx, 2
jb short loc_7cbd8a
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7cbde0:
cmp dword ptr [edi], 0
jne short loc_7cbdce
call near ptr _Z14RwMatrixCreatev
test eax, eax
mov dword ptr [edi], eax
je short loc_7cbdf2
jmp short loc_7cbdce
loc_7cbdf2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
