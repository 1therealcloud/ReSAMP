.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___ascii_strnicmp:near
extern ___tolower_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public strncasecmp
public loc_835ae3
public loc_835b02
public loc_835b0a
public loc_835b38
public loc_835b41
public loc_835b43
.text segment byte public use32 'CODE'
strncasecmp:
push ebp
mov ebp, esp
push ecx
push ebx
call near ptr __getptd
mov ebx, dword ptr [eax + 064h]
cmp ebx, dword ptr ds:[unk_8e2f14]
je short loc_835ae3
call near ptr ___updatetlocinfo
mov ebx, eax
loc_835ae3:
cmp dword ptr [ebp + 010h], 0
je short loc_835b41
cmp dword ptr [ebx + 014h], 0
jne short loc_835b02
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ___ascii_strnicmp
add esp, 0Ch
jmp short loc_835b43
loc_835b02:
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 0Ch]
loc_835b0a:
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
inc edi
dec dword ptr [ebp + 010h]
mov ecx, eax
je short loc_835b38
cmp dword ptr [ebp - 4], 0
je short loc_835b38
cmp dword ptr [ebp - 4], ecx
je short loc_835b0a
loc_835b38:
mov eax, dword ptr [ebp - 4]
pop edi
sub eax, ecx
pop esi
jmp short loc_835b43
loc_835b41:
xor eax, eax
loc_835b43:
pop ebx
leave
ret
.text ends
end
