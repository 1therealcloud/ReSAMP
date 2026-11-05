.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwTexDictionaryFindNamedTexture
public loc_7f3a09
public loc_7f3a1d
public loc_7f3a30
public loc_7f3a3d
public loc_7f3a4a
public loc_7f3a52
public loc_7f3a5c
public loc_7f3a5e
.text segment byte public use32 'CODE'
_RwTexDictionaryFindNamedTexture:
mov eax, dword ptr [esp + 4]
push ebx
add eax, 8
push ebp
push esi
push edi
mov ebx, dword ptr [eax]
mov dword ptr [esp + 014h], eax
cmp ebx, eax
je short loc_7f3a5c
mov ebp, dword ptr [esp + 018h]
loc_7f3a09:
lea eax, [ebx - 8]
lea ecx, [eax + 010h]
test ecx, ecx
je short loc_7f3a52
mov esi, ecx
mov edi, ebp
mov cl, byte ptr [esi]
test cl, cl
je short loc_7f3a4a
loc_7f3a1d:
mov dl, byte ptr [edi]
test dl, dl
je short loc_7f3a4a
cmp cl, 061h
jl short loc_7f3a30
cmp cl, 07Ah
jg short loc_7f3a30
add cl, 0E0h
loc_7f3a30:
cmp dl, 061h
jl short loc_7f3a3d
cmp dl, 07Ah
jg short loc_7f3a3d
add dl, 0E0h
loc_7f3a3d:
db 03Ah,0CAh ; cmp cl, dl
jne short loc_7f3a52
mov cl, byte ptr [esi + 1]
inc esi
inc edi
test cl, cl
jne short loc_7f3a1d
loc_7f3a4a:
mov cl, byte ptr [esi]
mov dl, byte ptr [edi]
db 03Ah,0CAh ; cmp cl, dl
je short loc_7f3a5e
loc_7f3a52:
mov ebx, dword ptr [ebx]
mov eax, dword ptr [esp + 014h]
cmp ebx, eax
jne short loc_7f3a09
loc_7f3a5c:
xor eax, eax
loc_7f3a5e:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
