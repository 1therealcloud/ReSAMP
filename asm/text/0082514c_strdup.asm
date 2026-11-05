.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_c9c40c:byte
extern unk_c9c410:byte
public __strdup
public loc_825173
.text segment byte public use32 'CODE'
__strdup:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_825173
push esi
call near ptr _strlen
inc eax
push eax
call near ptr _malloc
test eax, eax
pop ecx
pop ecx
je short loc_825173
push esi
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
pop esi
ret
loc_825173:
xor eax, eax
pop esi
ret
mov eax, dword ptr ds:[unk_c9c40c]
ret
mov eax, offset unk_c9c410
ret
.text ends
end
