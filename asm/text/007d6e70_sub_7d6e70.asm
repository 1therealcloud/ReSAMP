.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern loc_600000:near
public sub_7d6e70
public loc_7d6ea1
public loc_7d6eb0
public loc_7d6eb5
public loc_7d6eb8
public loc_7d6ebe
public loc_7d6ef1
public loc_7d6f0e
public loc_7d6f1f
public loc_7d6f30
public loc_7d6f43
public loc_7d6f51
public loc_7d6f5d
public loc_7d6f6a
public loc_7d6f7b
public loc_7d6f7f
public loc_7d6f8d
public loc_7d6f97
public loc_7d6fa9
public loc_7d6fac
public loc_7d6fc2
public loc_7d6fcf
.text segment byte public use32 'CODE'
sub_7d6e70:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push ebx
mov bl, 8
mov eax, dword ptr [edx + 070h]
test ah, 010h
je short loc_7d6ebe
mov al, byte ptr [ecx + 019h]
cmp al, 3
jne short loc_7d6ea1
cmp word ptr [edx + 011Ah], 0
setne al
lea eax, [eax*4 + 2]
mov byte ptr [ecx + 019h], al
jmp short loc_7d6eb5
loc_7d6ea1:
cmp word ptr [edx + 011Ah], 0
je short loc_7d6eb0
or al, 4
mov byte ptr [ecx + 019h], al
loc_7d6eb0:
cmp byte ptr [ecx + 018h], bl
jae short loc_7d6eb8
loc_7d6eb5:
mov byte ptr [ecx + 018h], bl
loc_7d6eb8:
mov word ptr [ecx + 016h], 0
loc_7d6ebe:
mov al, byte ptr [edx + 070h]
push esi
test al, al
jns short loc_7d6ef1
mov al, byte ptr [ecx + 019h]
push edi
and al, 0FBh
mov word ptr [ecx + 016h], 0
mov byte ptr [ecx + 019h], al
lea eax, [edx + 0138h]
lea esi, [ecx + 05Ah]
mov edi, dword ptr [eax]
mov dword ptr [esi], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [esi + 4], edi
pop edi
mov ax, word ptr [eax + 8]
mov word ptr [esi + 8], ax
loc_7d6ef1:
mov eax, dword ptr [edx + 070h]
test ah, 020h
je short loc_7d6f0e
mov eax, dword ptr [edx + 015Ch]
mov dword ptr [ecx + 028h], eax
mov eax, dword ptr [edx + 01E4h]
mov dword ptr [ecx + 0FCh], eax
loc_7d6f0e:
mov eax, dword ptr [edx + 070h]
test ah, 4
je short loc_7d6f1f
cmp byte ptr [ecx + 018h], 010h
jne short loc_7d6f1f
mov byte ptr [ecx + 018h], bl
loc_7d6f1f:
test byte ptr [edx + 070h], 040h
je short loc_7d6f43
mov al, byte ptr [ecx + 019h]
cmp al, 2
je short loc_7d6f30
cmp al, 6
jne short loc_7d6f43
loc_7d6f30:
mov eax, dword ptr [edx + 01A0h]
test eax, eax
je short loc_7d6f43
cmp byte ptr [ecx + 018h], bl
jne short loc_7d6f43
mov byte ptr [ecx + 019h], 3
loc_7d6f43:
test byte ptr [edx + 070h], 4
je short loc_7d6f51
cmp byte ptr [ecx + 018h], bl
jae short loc_7d6f51
mov byte ptr [ecx + 018h], bl
loc_7d6f51:
mov eax, dword ptr [edx + 070h]
test ah, 040h
je short loc_7d6f5d
or byte ptr [ecx + 019h], 2
loc_7d6f5d:
test dword ptr [edx + 070h], offset loc_600000
je short loc_7d6f6a
and byte ptr [ecx + 019h], 0FDh
loc_7d6f6a:
mov al, byte ptr [ecx + 019h]
cmp al, 3
je short loc_7d6f7b
test al, 2
je short loc_7d6f7b
mov byte ptr [ecx + 01Dh], 3
jmp short loc_7d6f7f
loc_7d6f7b:
mov byte ptr [ecx + 01Dh], 1
loc_7d6f7f:
test dword ptr [edx + 070h], 040000h
je short loc_7d6f8d
and al, 0FBh
mov byte ptr [ecx + 019h], al
loc_7d6f8d:
mov al, byte ptr [ecx + 019h]
test al, 4
je short loc_7d6f97
inc byte ptr [ecx + 01Dh]
loc_7d6f97:
test dword ptr [edx + 070h], 08000h
pop esi
je short loc_7d6fac
cmp al, 2
je short loc_7d6fa9
test al, al
jne short loc_7d6fac
loc_7d6fa9:
inc byte ptr [ecx + 01Dh]
loc_7d6fac:
test dword ptr [edx + 070h], 0100000h
je short loc_7d6fcf
mov al, byte ptr [edx + 064h]
mov bl, byte ptr [ecx + 018h]
db 03Ah,0D8h ; cmp bl, al
jae short loc_7d6fc2
mov byte ptr [ecx + 018h], al
loc_7d6fc2:
mov dl, byte ptr [edx + 065h]
mov al, byte ptr [ecx + 01Dh]
db 03Ah,0C2h ; cmp al, dl
jae short loc_7d6fcf
mov byte ptr [ecx + 01Dh], dl
loc_7d6fcf:
mov al, byte ptr [ecx + 018h]
pop ebx
imul byte ptr [ecx + 01Dh]
mov byte ptr [ecx + 01Eh], al
and eax, 0FFh
imul eax, dword ptr [ecx]
add eax, 7
shr eax, 3
mov dword ptr [ecx + 0Ch], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
