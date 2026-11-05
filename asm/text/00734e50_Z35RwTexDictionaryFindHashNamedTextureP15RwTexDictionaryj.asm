.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj
public loc_734e65
public loc_734e7c
public loc_734e82
public loc_734e89
.text segment byte public use32 'CODE'
_Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
add ebx, 8
push esi
mov esi, dword ptr [ebx]
cmp esi, ebx
push edi
je short loc_734e82
mov ebp, dword ptr [esp + 018h]
loc_734e65:
lea edi, [esi - 8]
lea eax, [edi + 010h]
test eax, eax
je short loc_734e7c
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp eax, ebp
je short loc_734e89
loc_734e7c:
mov esi, dword ptr [esi]
cmp esi, ebx
jne short loc_734e65
loc_734e82:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_734e89:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
