.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
public loc_7f374a
public loc_7f3760
public loc_7f3769
.text segment byte public use32 'CODE'
_Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov eax, dword ptr [ecx + 8]
push edi
lea edi, [ecx + 8]
cmp eax, edi
je short loc_7f3769
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_7f374a:
mov esi, dword ptr [eax]
add eax, -8
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_7f3760
cmp esi, edi
mov eax, esi
jne short loc_7f374a
loc_7f3760:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7f3769:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
ret
.text ends
end
