.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __fflush_lk:near
extern __lock:near
extern __lock_file2:near
extern __try:near
extern sub_823e51:near
extern sub_823e62:near
extern unk_888000:byte
extern unk_c9c418:byte
extern unk_c9d420:byte
public sub_823db1
public loc_823dd2
public loc_823e28
public loc_823e41
public loc_823e49
.text segment byte public use32 'CODE'
sub_823db1:
push 014h
push offset unk_888000
call near ptr __try
xor edi, edi
mov dword ptr [ebp - 01Ch], edi
mov dword ptr [ebp - 020h], edi
push 1
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], edi
xor esi, esi
loc_823dd2:
mov dword ptr [ebp - 024h], esi
cmp esi, dword ptr ds:[unk_c9d420]
jge near ptr sub_823e62
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [eax + esi*4]
cmp eax, edi
je short loc_823e49
test byte ptr [eax + 0Ch], 083h
je short loc_823e49
push eax
push esi
call near ptr __lock_file2
pop ecx
pop ecx
xor edx, edx
inc edx
mov dword ptr [ebp - 4], edx
mov eax, dword ptr ds:[unk_c9c418]
mov eax, dword ptr [eax + esi*4]
mov ecx, dword ptr [eax + 0Ch]
test cl, 083h
je short loc_823e41
cmp dword ptr [ebp + 8], edx
jne short loc_823e28
push eax
call near ptr __fflush_lk
pop ecx
cmp eax, -1
je short loc_823e41
inc dword ptr [ebp - 01Ch]
jmp short loc_823e41
loc_823e28:
cmp dword ptr [ebp + 8], edi
jne short loc_823e41
test cl, 2
je short loc_823e41
push eax
call near ptr __fflush_lk
pop ecx
cmp eax, -1
jne short loc_823e41
or dword ptr [ebp - 020h], eax
loc_823e41:
mov dword ptr [ebp - 4], edi
call near ptr sub_823e51
loc_823e49:
inc esi
jmp short loc_823dd2
xor edi, edi
mov esi, dword ptr [ebp - 024h]
.text ends
end
