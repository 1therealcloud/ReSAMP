.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82f12b:near
extern unk_8e3780:byte
public sub_82f77d
public loc_82f78e
public loc_82f7a1
public loc_82f7cd
public loc_82f7dd
public loc_82f7e7
public loc_82f800
public loc_82f806
public loc_82f81c
public loc_82f81e
.text segment byte public use32 'CODE'
sub_82f77d:
push ebp
mov ebp, esp
push edi
mov edi, dword ptr [ebp + 01Ch]
test edi, edi
jne short loc_82f78e
mov eax, dword ptr [ebp + 8]
mov edi, dword ptr [eax + 04Ch]
loc_82f78e:
mov eax, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [ebp + 01Ch], eax
jbe near ptr loc_82f81c
push ebx
push esi
mov esi, dword ptr [ebp + 014h]
loc_82f7a1:
mov al, byte ptr [esi]
test al, al
je short loc_82f806
cmp al, 025h
je short loc_82f7dd
mov edx, dword ptr ds:[unk_8e3780]
movzx ecx, al
test byte ptr [edx + ecx*2 + 1], 080h
je short loc_82f7cd
cmp dword ptr [ebp + 01Ch], 1
jbe short loc_82f7cd
mov ecx, dword ptr [ebp + 0Ch]
mov byte ptr [ecx], al
inc dword ptr [ebp + 0Ch]
inc esi
dec dword ptr [ebp + 01Ch]
loc_82f7cd:
mov al, byte ptr [esi]
mov ecx, dword ptr [ebp + 0Ch]
mov byte ptr [ecx], al
inc dword ptr [ebp + 0Ch]
inc esi
dec dword ptr [ebp + 01Ch]
jmp short loc_82f800
loc_82f7dd:
inc esi
xor eax, eax
cmp byte ptr [esi], 023h
jne short loc_82f7e7
inc eax
inc esi
loc_82f7e7:
mov edx, dword ptr [ebp + 018h]
push eax
mov al, byte ptr [esi]
push edi
push dword ptr [ebp + 8]
lea ebx, [ebp + 01Ch]
lea ecx, [ebp + 0Ch]
call near ptr sub_82f12b
add esp, 0Ch
inc esi
loc_82f800:
cmp dword ptr [ebp + 01Ch], 0
ja short loc_82f7a1
loc_82f806:
cmp dword ptr [ebp + 01Ch], 0
pop esi
pop ebx
jbe short loc_82f81c
mov eax, dword ptr [ebp + 0Ch]
and byte ptr [eax], 0
mov eax, dword ptr [ebp + 010h]
sub eax, dword ptr [ebp + 01Ch]
jmp short loc_82f81e
loc_82f81c:
xor eax, eax
loc_82f81e:
pop edi
pop ebp
ret
.text ends
end
