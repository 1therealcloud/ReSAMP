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
public _sub_56D390
public loc_56d3b0
public loc_56d3e4
public loc_56d3f5
.text segment byte public use32 'CODE'
_sub_56D390:
mov eax, dword ptr [esp + 4]
push esi
push edi
push offset unk_b9b870
push eax
call near ptr _sub_56D2E0
mov edi, offset unk_b9b870
add esp, 8
dec edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56d3b0:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_56d3b0
mov cx, word ptr ds:[unk_865008]
mov eax, dword ptr [esp + 010h]
mov dl, byte ptr ds:[unk_86500a]
mov word ptr [edi], cx
push offset unk_b9b7f0
push eax
mov byte ptr [edi + 2], dl
call near ptr _sub_56D2E0
mov eax, offset unk_b9b7f0
add esp, 8
mov ecx, eax
loc_56d3e4:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_56d3e4
mov edi, offset unk_b9b870
sub eax, ecx
mov esi, ecx
dec edi
loc_56d3f5:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_56d3f5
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
ret
db 090h,090h,090h,090h,090h
.text ends
end
