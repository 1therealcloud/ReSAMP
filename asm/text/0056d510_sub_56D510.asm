.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_56D2E0:near
extern nullsub_94:near
extern unk_865008:byte
extern unk_86500a:byte
extern unk_b9b7f0:byte
extern unk_b9b870:byte
public _sub_56D510
public loc_56d530
public loc_56d564
public loc_56d575
public loc_56d591
public loc_56d5b8
public loc_56d5d0
public loc_56d5f0
public loc_56d617
public loc_56d628
.text segment byte public use32 'CODE'
_sub_56D510:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
push offset unk_b9b870
push eax
call near ptr _sub_56D2E0
mov edi, offset unk_b9b870
add esp, 8
dec edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_56d530:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d530
mov bp, word ptr ds:[unk_865008]
mov ecx, dword ptr [esp + 018h]
mov bl, byte ptr ds:[unk_86500a]
push offset unk_b9b7f0
mov word ptr [edi], bp
push ecx
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d564:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d564
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d575:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d575
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, offset unk_b9b870
dec edi
loc_56d591:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d591
mov edx, dword ptr [esp + 01Ch]
push offset unk_b9b7f0
mov word ptr [edi], bp
push edx
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d5b8:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d5b8
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_56d5d0:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d5d0
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, offset unk_b9b870
dec edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_56d5f0:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d5f0
mov eax, dword ptr [esp + 020h]
push offset unk_b9b7f0
mov word ptr [edi], bp
push eax
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d617:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d617
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d628:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d628
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
push offset unk_b9b870
rep movsb
call near ptr nullsub_94
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
