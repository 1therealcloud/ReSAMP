.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPtoLCID:near
extern __imp__GetCPInfo@8:byte
extern _setSBCS:near
extern sub_82aad4:near
extern sub_832f9d:near
extern unk_8e31bc:byte
extern unk_8e39e8:byte
extern unk_8e39f0:byte
extern unk_8e39f4:byte
extern unk_8e3a00:byte
extern unk_c9af8c:byte
extern unk_c9c080:byte
extern unk_c9c088:byte
extern unk_c9c0a0:byte
extern unk_c9c0a1:byte
extern unk_c9c1a4:byte
extern unk_c9c1b0:byte
public sub_83319e
public loc_8331c3
public loc_83321a
public loc_833230
public loc_83324c
public loc_833252
public loc_83326c
public loc_833277
public loc_83327b
public loc_83327f
public loc_8332b9
public loc_8332c1
public loc_8332d1
public loc_8332d6
public loc_8332f9
public loc_8332ff
public loc_83330b
public loc_833313
public loc_833318
public loc_833321
public loc_833324
.text segment byte public use32 'CODE'
sub_83319e:
push ebp
mov ebp, esp
sub esp, 01Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
mov esi, dword ptr [ebp + 8]
xor ebx, ebx
cmp esi, ebx
mov dword ptr [ebp - 4], eax
push edi
je near ptr loc_833313
xor edx, edx
xor eax, eax
loc_8331c3:
cmp dword ptr [eax + unk_8e39f0], esi
je short loc_833230
add eax, 030h
inc edx
cmp eax, 0F0h
jb short loc_8331c3
lea eax, [ebp - 01Ch]
push eax
push esi
call dword ptr ds:[__imp__GetCPInfo@8]
cmp eax, 1
jne near ptr loc_83330b
push 040h
xor eax, eax
cmp dword ptr [ebp - 01Ch], 1
pop ecx
mov edi, offset unk_c9c0a0
rep stosd
stosb
mov dword ptr ds:[unk_c9c1a4], esi
mov dword ptr ds:[unk_c9c080], ebx
jbe near ptr loc_8332f9
cmp byte ptr [ebp - 016h], 0
je near ptr loc_8332d1
lea ecx, [ebp - 015h]
loc_83321a:
mov dl, byte ptr [ecx]
test dl, dl
je near ptr loc_8332d1
movzx eax, byte ptr [ecx - 1]
movzx edx, dl
jmp near ptr loc_8332c1
loc_833230:
push 040h
xor eax, eax
pop ecx
mov edi, offset unk_c9c0a0
rep stosd
lea ecx, [edx + edx*2]
shl ecx, 4
mov dword ptr [ebp - 8], ebx
stosb
lea ebx, [ecx + unk_8e3a00]
loc_83324c:
mov al, byte ptr [ebx]
mov esi, ebx
jmp short loc_83327b
loc_833252:
mov dl, byte ptr [esi + 1]
test dl, dl
je short loc_83327f
movzx eax, al
movzx edi, dl
cmp eax, edi
ja short loc_833277
mov edx, dword ptr [ebp - 8]
mov dl, byte ptr [edx + unk_8e39e8]
loc_83326c:
or byte ptr [eax + unk_c9c0a1], dl
inc eax
cmp eax, edi
jbe short loc_83326c
loc_833277:
inc esi
inc esi
mov al, byte ptr [esi]
loc_83327b:
test al, al
jne short loc_833252
loc_83327f:
inc dword ptr [ebp - 8]
add ebx, 8
cmp dword ptr [ebp - 8], 4
jb short loc_83324c
mov eax, dword ptr [ebp + 8]
mov dword ptr ds:[unk_c9c1a4], eax
mov dword ptr ds:[unk_c9c088], 1
call near ptr _CPtoLCID
lea ecx, [ecx + unk_8e39f4]
mov esi, ecx
mov edi, offset unk_c9c1b0
movsd
movsd
mov dword ptr ds:[unk_c9c080], eax
movsd
jmp short loc_833318
loc_8332b9:
or byte ptr [eax + unk_c9c0a1], 4
inc eax
loc_8332c1:
cmp eax, edx
jbe short loc_8332b9
inc ecx
inc ecx
cmp byte ptr [ecx - 1], 0
jne near ptr loc_83321a
loc_8332d1:
xor ecx, ecx
inc ecx
mov eax, ecx
loc_8332d6:
or byte ptr [eax + unk_c9c0a1], 8
inc eax
cmp eax, 0FFh
jb short loc_8332d6
mov eax, esi
call near ptr _CPtoLCID
mov dword ptr ds:[unk_c9c080], eax
mov dword ptr ds:[unk_c9c088], ecx
jmp short loc_8332ff
loc_8332f9:
mov dword ptr ds:[unk_c9c088], ebx
loc_8332ff:
xor eax, eax
mov edi, offset unk_c9c1b0
stosd
stosd
stosd
jmp short loc_833318
loc_83330b:
cmp dword ptr ds:[unk_c9af8c], ebx
je short loc_833321
loc_833313:
call near ptr _setSBCS
loc_833318:
call near ptr sub_832f9d
xor eax, eax
jmp short loc_833324
loc_833321:
or eax, 0FFFFFFFFh
loc_833324:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
