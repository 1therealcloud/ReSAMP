.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___initmbctable:near
extern _free:near
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_c9ac28:byte
extern unk_c9ac50:byte
extern unk_c9d424:byte
extern unk_c9d430:byte
public __setenvp
public loc_82d905
public loc_82d913
public loc_82d918
public loc_82d923
public loc_82d943
public loc_82d948
public loc_82d951
public loc_82d979
public loc_82d97b
public loc_82d99e
public loc_82d9a0
public loc_82d9a4
.text segment byte public use32 'CODE'
__setenvp:
push ebx
xor ebx, ebx
cmp dword ptr ds:[unk_c9d430], ebx
push esi
push edi
jne short loc_82d905
call near ptr ___initmbctable
loc_82d905:
mov esi, dword ptr ds:[unk_c9ac50]
xor edi, edi
cmp esi, ebx
jne short loc_82d923
jmp short loc_82d943
loc_82d913:
cmp al, 03Dh
je short loc_82d918
inc edi
loc_82d918:
push esi
call near ptr _strlen
pop ecx
lea esi, [esi + eax*1 + 1]
loc_82d923:
mov al, byte ptr [esi]
db 03Ah,0C3h ; cmp al, bl
jne short loc_82d913
lea eax, [edi*4 + 4]
push eax
call near ptr _malloc
mov edi, eax
cmp edi, ebx
pop ecx
mov dword ptr ds:[unk_c9ac28], edi
jne short loc_82d948
loc_82d943:
or eax, 0FFFFFFFFh
jmp short loc_82d9a0
loc_82d948:
mov esi, dword ptr ds:[unk_c9ac50]
push ebp
jmp short loc_82d97b
loc_82d951:
push esi
call near ptr _strlen
mov ebp, eax
inc ebp
cmp byte ptr [esi], 03Dh
pop ecx
je short loc_82d979
push ebp
call near ptr _malloc
cmp eax, ebx
pop ecx
mov dword ptr [edi], eax
je short loc_82d9a4
push esi
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
add edi, 4
loc_82d979:
add esi, ebp
loc_82d97b:
cmp byte ptr [esi], bl
jne short loc_82d951
push dword ptr ds:[unk_c9ac50]
call near ptr _free
mov dword ptr ds:[unk_c9ac50], ebx
mov dword ptr [edi], ebx
mov dword ptr ds:[unk_c9d424], 1
xor eax, eax
loc_82d99e:
pop ecx
pop ebp
loc_82d9a0:
pop edi
pop esi
pop ebx
ret
loc_82d9a4:
push dword ptr ds:[unk_c9ac28]
call near ptr _free
mov dword ptr ds:[unk_c9ac28], ebx
or eax, 0FFFFFFFFh
jmp short loc_82d99e
.text ends
end
