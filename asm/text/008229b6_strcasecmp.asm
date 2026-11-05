.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___ascii_stricmp:near
extern ___tolower_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public strcasecmp
public loc_8229d2
public loc_8229e7
public loc_8229ef
public loc_822a18
public loc_822a1c
.text segment byte public use32 'CODE'
strcasecmp:
push ebp
mov ebp, esp
push ecx
push ebx
call near ptr __getptd
mov ebx, dword ptr [eax + 064h]
cmp ebx, dword ptr ds:[unk_8e2f14]
je short loc_8229d2
call near ptr ___updatetlocinfo
mov ebx, eax
loc_8229d2:
cmp dword ptr [ebx + 014h], 0
jne short loc_8229e7
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ___ascii_stricmp
pop ecx
pop ecx
jmp short loc_822a1c
loc_8229e7:
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 0Ch]
loc_8229ef:
movzx eax, byte ptr [esi]
push eax
push ebx
call near ptr ___tolower_mt
mov dword ptr [ebp - 4], eax
movzx eax, byte ptr [edi]
push eax
push ebx
inc esi
call near ptr ___tolower_mt
add esp, 010h
mov ecx, eax
mov eax, dword ptr [ebp - 4]
inc edi
test eax, eax
je short loc_822a18
cmp eax, ecx
je short loc_8229ef
loc_822a18:
pop edi
sub eax, ecx
pop esi
loc_822a1c:
pop ebx
leave
ret
db 0CCh
.text ends
end
