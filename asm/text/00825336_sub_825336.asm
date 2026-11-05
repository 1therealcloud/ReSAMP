.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Control:byte
extern _memset:near
extern _strcpy_0:near
extern _strcspn:near
extern strncpy:near
public sub_825336
public loc_825372
public loc_825379
public loc_825380
public loc_82539c
public loc_8253b5
public loc_8253c9
public loc_8253d2
public loc_8253d4
public loc_8253eb
public loc_8253fc
public loc_8253ff
public loc_825400
public loc_825404
.text segment byte public use32 'CODE'
sub_825336:
push ebp
mov ebp, esp
push esi
push edi
mov edi, dword ptr [ebp + 8]
push 090h
push 0
push edi
call near ptr _memset
mov esi, dword ptr [ebp + 0Ch]
mov al, byte ptr [esi]
add esp, 0Ch
test al, al
je short loc_825372
cmp al, 02Eh
jne short loc_825379
lea eax, [esi + 1]
cmp byte ptr [eax], 0
je short loc_825379
push eax
add edi, 080h
push edi
call near ptr _strcpy_0
pop ecx
pop ecx
loc_825372:
xor eax, eax
jmp near ptr loc_825400
loc_825379:
and dword ptr [ebp + 0Ch], 0
push ebx
jmp short loc_8253eb
loc_825380:
cmp dword ptr [ebp + 0Ch], 0
lea edi, [eax + esi*1]
mov bl, byte ptr [edi]
jne short loc_82539c
cmp eax, 040h
jae short loc_8253fc
cmp bl, 02Eh
je short loc_8253fc
push eax
push esi
push dword ptr [ebp + 8]
jmp short loc_8253d4
loc_82539c:
cmp dword ptr [ebp + 0Ch], 1
jne short loc_8253b5
cmp eax, 040h
jae short loc_8253fc
cmp bl, 05Fh
je short loc_8253fc
push eax
mov eax, dword ptr [ebp + 8]
add eax, 040h
jmp short loc_8253d2
loc_8253b5:
cmp dword ptr [ebp + 0Ch], 2
jne short loc_8253fc
cmp eax, 010h
jae short loc_8253fc
test bl, bl
je short loc_8253c9
cmp bl, 02Ch
jne short loc_8253fc
loc_8253c9:
push eax
mov eax, dword ptr [ebp + 8]
add eax, 080h
loc_8253d2:
push esi
push eax
loc_8253d4:
call near ptr strncpy
add esp, 0Ch
cmp bl, 02Ch
je short loc_825404
test bl, bl
je short loc_825404
inc dword ptr [ebp + 0Ch]
lea esi, [edi + 1]
loc_8253eb:
push offset Control
push esi
call near ptr _strcspn
test eax, eax
pop ecx
pop ecx
jne short loc_825380
loc_8253fc:
or eax, 0FFFFFFFFh
loc_8253ff:
pop ebx
loc_825400:
pop edi
pop esi
pop ebp
ret
loc_825404:
xor eax, eax
jmp short loc_8253ff
.text ends
end
