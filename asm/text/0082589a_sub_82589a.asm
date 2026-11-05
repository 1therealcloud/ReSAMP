.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Source:byte
extern __setlocale_get_all:near
extern _free:near
extern _strcmp:near
extern _strcspn:near
extern _strlen:near
extern _strpbrk:near
extern possibleCensoring?:near
extern strncmp:near
extern strncpy:near
extern sub_82567c:near
extern sub_82aad4:near
extern unk_888268:byte
extern unk_8e3054:byte
extern unk_8e305c:byte
extern unk_8e308c:byte
extern unk_8e3090:byte
extern unk_8e31bc:byte
public sub_82589a
public loc_8258cd
public loc_8258dc
public loc_82590b
public loc_825944
public loc_825947
public loc_825964
public loc_825972
public loc_82598b
public loc_8259b6
public loc_8259c7
public loc_8259ce
public loc_8259d3
public loc_8259d5
public loc_8259d7
public loc_8259ea
public loc_8259ee
public loc_825a0d
public loc_825a35
public loc_825a38
public loc_825a69
.text segment byte public use32 'CODE'
sub_82589a:
push ebp
lea ebp, [esp - 078h]
sub esp, 094h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 07Ch]
push ebx
push esi
mov esi, edx
xor ebx, ebx
cmp esi, ebx
push edi
mov dword ptr [ebp + 074h], eax
mov edi, ecx
je short loc_8258dc
cmp edi, ebx
je short loc_8258cd
push edi
call near ptr sub_82567c
pop ecx
jmp near ptr loc_8259d3
loc_8258cd:
lea eax, [esi + esi*2]
mov esi, dword ptr [eax*4 + unk_8e3054]
jmp near ptr loc_8259d5
loc_8258dc:
cmp edi, ebx
mov dword ptr [ebp + 06Ch], 1
mov dword ptr [ebp + 070h], ebx
je near ptr loc_8259ce
cmp byte ptr [edi], 04Ch
jne near ptr loc_8259ee
cmp byte ptr [edi + 1], 043h
jne near ptr loc_8259ee
cmp byte ptr [edi + 2], 05Fh
jne near ptr loc_8259ee
loc_82590b:
push offset unk_888268
push edi
call near ptr _strpbrk
mov ebx, eax
test ebx, ebx
pop ecx
pop ecx
je near ptr loc_8259ea
sub eax, edi
mov dword ptr [ebp + 06Ch], eax
je near ptr loc_8259ea
cmp byte ptr [ebx], 03Bh
je near ptr loc_8259ea
mov dword ptr [ebp + 068h], 1
mov esi, offset unk_8e305c
jmp short loc_825947
loc_825944:
mov eax, dword ptr [ebp + 06Ch]
loc_825947:
push eax
push edi
push dword ptr [esi]
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_825964
push dword ptr [esi]
call near ptr _strlen
cmp dword ptr [ebp + 06Ch], eax
pop ecx
je short loc_825972
loc_825964:
inc dword ptr [ebp + 068h]
add esi, 0Ch
cmp esi, offset unk_8e308c
jle short loc_825944
loc_825972:
inc ebx
push offset Source
push ebx
call near ptr _strcspn
mov edi, eax
test edi, edi
pop ecx
pop ecx
jne short loc_82598b
cmp byte ptr [ebx], 03Bh
jne short loc_8259ea
loc_82598b:
mov esi, dword ptr [ebp + 068h]
cmp esi, 5
jg short loc_8259b6
push edi
lea eax, [ebp - 01Ch]
push ebx
push eax
call near ptr strncpy
and byte ptr [ebp + edi*1 - 01Ch], 0
lea eax, [ebp - 01Ch]
push eax
call near ptr sub_82567c
add esp, 010h
test eax, eax
je short loc_8259b6
inc dword ptr [ebp + 070h]
loc_8259b6:
add edi, ebx
cmp byte ptr [edi], 0
je short loc_8259c7
inc edi
cmp byte ptr [edi], 0
jne near ptr loc_82590b
loc_8259c7:
xor esi, esi
cmp dword ptr [ebp + 070h], esi
je short loc_8259d5
loc_8259ce:
call near ptr __setlocale_get_all
loc_8259d3:
mov esi, eax
loc_8259d5:
mov eax, esi
loc_8259d7:
mov ecx, dword ptr [ebp + 074h]
xor ecx, dword ptr [ebp + 07Ch]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
add ebp, 078h
leave
ret
loc_8259ea:
xor eax, eax
jmp short loc_8259d7
loc_8259ee:
push ebx
push ebx
push ebx
lea eax, [ebp - 01Ch]
push eax
push edi
call near ptr possibleCensoring?
mov esi, eax
add esp, 014h
cmp esi, ebx
je short loc_8259d5
mov edi, offset unk_8e3054
xor esi, esi
mov ebx, edi
loc_825a0d:
cmp ebx, edi
je short loc_825a38
push dword ptr [ebx]
lea eax, [ebp - 01Ch]
push eax
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
je short loc_825a35
lea eax, [ebp - 01Ch]
push eax
call near ptr sub_82567c
test eax, eax
pop ecx
jne short loc_825a35
and dword ptr [ebp + 06Ch], eax
jmp short loc_825a38
loc_825a35:
inc dword ptr [ebp + 070h]
loc_825a38:
add ebx, 0Ch
inc esi
cmp ebx, offset unk_8e3090
jle short loc_825a0d
xor edi, edi
cmp dword ptr [ebp + 06Ch], edi
je short loc_825a69
call near ptr __setlocale_get_all
push dword ptr ds:[unk_8e3054]
mov esi, eax
call near ptr _free
pop ecx
mov dword ptr ds:[unk_8e3054], edi
jmp near ptr loc_8259d5
loc_825a69:
cmp dword ptr [ebp + 070h], edi
jne near ptr loc_8259ce
xor esi, esi
jmp near ptr loc_8259d5
.text ends
end
