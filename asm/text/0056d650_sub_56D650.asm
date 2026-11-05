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
public _sub_56D650
public loc_56d670
public loc_56d6a4
public loc_56d6b5
public loc_56d6d1
public loc_56d6f8
public loc_56d710
public loc_56d730
public loc_56d757
public loc_56d768
public loc_56d784
public loc_56d7b0
public loc_56d7c1
.text segment byte public use32 'CODE'
_sub_56D650:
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
loc_56d670:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d670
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
loc_56d6a4:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d6a4
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d6b5:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d6b5
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, offset unk_b9b870
dec edi
loc_56d6d1:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d6d1
mov edx, dword ptr [esp + 01Ch]
push offset unk_b9b7f0
mov word ptr [edi], bp
push edx
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d6f8:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d6f8
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_56d710:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d710
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, offset unk_b9b870
dec edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_56d730:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d730
mov eax, dword ptr [esp + 020h]
push offset unk_b9b7f0
mov word ptr [edi], bp
push eax
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d757:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d757
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d768:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d768
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, offset unk_b9b870
dec edi
loc_56d784:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d784
mov ecx, dword ptr [esp + 024h]
push offset unk_b9b7f0
mov word ptr [edi], bp
push ecx
mov byte ptr [edi + 2], bl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
jmp short loc_56d7b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56d7b0:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d7b0
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d7c1:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d7c1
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
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
