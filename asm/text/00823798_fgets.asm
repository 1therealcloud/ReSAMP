.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __filbuf:near
extern __lock_file:near
extern __try:near
extern sub_823816:near
extern unk_887f80:byte
public _fgets
public loc_8237b6
public loc_8237c7
public loc_8237db
public loc_8237e2
public loc_8237f4
public loc_8237fe
public loc_823801
public loc_82380d
.text segment byte public use32 'CODE'
_fgets:
push 018h
push offset unk_887f80
call near ptr __try
mov ebx, dword ptr [ebp + 8]
mov edi, ebx
mov dword ptr [ebp - 01Ch], ebx
cmp dword ptr [ebp + 0Ch], 0
jg short loc_8237b6
xor eax, eax
jmp short loc_82380d
loc_8237b6:
mov esi, dword ptr [ebp + 010h]
mov dword ptr [ebp - 020h], esi
push esi
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
loc_8237c7:
dec dword ptr [ebp + 0Ch]
je short loc_8237fe
dec dword ptr [esi + 4]
js short loc_8237db
mov ecx, dword ptr [esi]
movzx eax, byte ptr [ecx]
inc ecx
mov dword ptr [esi], ecx
jmp short loc_8237e2
loc_8237db:
push esi
call near ptr __filbuf
pop ecx
loc_8237e2:
mov dword ptr [ebp - 024h], eax
cmp eax, -1
jne short loc_8237f4
cmp edi, ebx
jne short loc_8237fe
and dword ptr [ebp - 01Ch], 0
jmp short loc_823801
loc_8237f4:
mov byte ptr [edi], al
inc edi
mov dword ptr [ebp - 028h], edi
cmp al, 0Ah
jne short loc_8237c7
loc_8237fe:
and byte ptr [edi], 0
loc_823801:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823816
mov eax, dword ptr [ebp - 01Ch]
loc_82380d:
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp - 020h]
.text ends
end
