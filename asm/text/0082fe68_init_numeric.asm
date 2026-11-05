.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___free_lconv_num:near
extern _calloc:near
extern _free:near
extern _malloc:near
extern sub_835996:near
extern unk_8e2f14:byte
extern unk_8e378c:byte
extern unk_8e3790:byte
extern unk_8e3794:byte
extern unk_8e37bc:byte
extern unk_8e37d4:byte
extern unk_8e37d8:byte
extern unk_c9af00:byte
extern unk_c9af34:byte
extern unk_c9af38:byte
extern unk_c9af66:byte
extern unk_c9c2cc:byte
extern unk_c9c2d0:byte
public ___init_numeric
public loc_82fead
public loc_82fec9
public loc_82feff
public loc_82ff07
public loc_82ff2b
public loc_82ff73
public loc_82ff8a
public loc_82ff8e
public loc_82ff9f
public loc_82ffa0
public loc_82ffa7
public loc_82ffae
public loc_82ffbe
public loc_82ffdb
public loc_830007
public loc_830015
public loc_830030
.text segment byte public use32 'CODE'
___init_numeric:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
xor esi, esi
cmp dword ptr ds:[unk_c9af38], esi
push edi
jne short loc_82fec9
cmp dword ptr ds:[unk_c9af34], esi
jne short loc_82fec9
mov eax, dword ptr ds:[unk_c9c2cc]
cmp eax, esi
je short loc_82fead
cmp dword ptr [eax], esi
jne short loc_82fead
mov ecx, dword ptr ds:[unk_8e2f14]
cmp eax, dword ptr [ecx + 02Ch]
je short loc_82fead
push eax
call near ptr _free
push dword ptr ds:[unk_c9af00]
call near ptr _free
pop ecx
pop ecx
loc_82fead:
mov dword ptr ds:[unk_c9c2d0], esi
mov dword ptr ds:[unk_c9c2cc], esi
mov ebx, offset unk_8e378c
mov dword ptr ds:[unk_c9af00], esi
jmp near ptr loc_830015
loc_82fec9:
push 030h
push 1
call near ptr _calloc
mov ebx, eax
cmp ebx, esi
pop ecx
pop ecx
je short loc_82feff
mov esi, dword ptr ds:[unk_8e37bc]
push 0Ch
pop ecx
mov edi, ebx
push 4
rep movsd
call near ptr _malloc
xor esi, esi
cmp eax, esi
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_82ff07
push ebx
call near ptr _free
pop ecx
loc_82feff:
xor eax, eax
inc eax
jmp near ptr loc_830030
loc_82ff07:
mov dword ptr [eax], esi
cmp dword ptr ds:[unk_c9af38], esi
je near ptr loc_82ffbe
push 4
call near ptr _malloc
cmp eax, esi
pop ecx
mov dword ptr ds:[unk_c9c2d0], eax
jne short loc_82ff2b
xor esi, esi
inc esi
jmp short loc_82ff73
loc_82ff2b:
mov dword ptr [eax], esi
movzx esi, word ptr ds:[unk_c9af66]
push ebx
push 0Eh
push esi
push 1
call near ptr sub_835996
mov dword ptr [ebp - 4], eax
lea eax, [ebx + 4]
push eax
push 0Fh
push esi
push 1
call near ptr sub_835996
or dword ptr [ebp - 4], eax
lea edi, [ebx + 8]
push edi
push 010h
push esi
push 1
call near ptr sub_835996
add esp, 030h
or eax, dword ptr [ebp - 4]
je short loc_82ff8a
push ebx
call near ptr ___free_lconv_num
pop ecx
or esi, 0FFFFFFFFh
loc_82ff73:
push ebx
call near ptr _free
push dword ptr [ebp - 8]
call near ptr _free
pop ecx
pop ecx
mov eax, esi
jmp near ptr loc_830030
loc_82ff8a:
mov eax, dword ptr [edi]
jmp short loc_82ffa0
loc_82ff8e:
mov cl, byte ptr [eax]
cmp cl, 030h
jl short loc_82ffa7
cmp cl, 039h
jg short loc_82ffa7
sub cl, 030h
mov byte ptr [eax], cl
loc_82ff9f:
inc eax
loc_82ffa0:
cmp byte ptr [eax], 0
jne short loc_82ff8e
jmp short loc_82ffdb
loc_82ffa7:
cmp cl, 03Bh
jne short loc_82ff9f
mov esi, eax
loc_82ffae:
lea edi, [esi + 1]
mov cl, byte ptr [edi]
mov byte ptr [esi], cl
mov esi, edi
cmp byte ptr [esi], 0
jne short loc_82ffae
jmp short loc_82ffa0
loc_82ffbe:
mov eax, dword ptr ds:[unk_8e378c]
mov dword ptr ds:[unk_c9c2d0], esi
mov dword ptr [ebx], eax
mov eax, dword ptr ds:[unk_8e3790]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr ds:[unk_8e3794]
mov dword ptr [ebx + 8], eax
loc_82ffdb:
mov eax, dword ptr ds:[unk_c9c2cc]
test eax, eax
je short loc_830007
cmp dword ptr [eax], 0
jne short loc_830007
mov ecx, dword ptr ds:[unk_8e2f14]
cmp eax, dword ptr [ecx + 02Ch]
je short loc_830007
push eax
call near ptr _free
push dword ptr ds:[unk_c9af00]
call near ptr _free
pop ecx
pop ecx
loc_830007:
mov eax, dword ptr [ebp - 8]
mov dword ptr ds:[unk_c9c2cc], eax
mov dword ptr ds:[unk_c9af00], ebx
loc_830015:
mov dword ptr ds:[unk_8e37bc], ebx
mov eax, dword ptr [ebx]
mov al, byte ptr [eax]
mov byte ptr ds:[unk_8e37d4], al
mov dword ptr ds:[unk_8e37d8], 1
xor eax, eax
loc_830030:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
