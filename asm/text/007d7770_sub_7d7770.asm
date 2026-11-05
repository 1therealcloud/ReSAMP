.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d7770
public loc_7d7790
public loc_7d779c
public loc_7d77b6
.text segment byte public use32 'CODE'
sub_7d7770:
push esi
mov esi, dword ptr [esp + 8]
cmp byte ptr [esi + 9], 010h
jne short loc_7d77b6
xor eax, eax
mov ecx, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 0Ah]
mov edx, ecx
imul eax, dword ptr [esi]
test eax, eax
jbe short loc_7d779c
push edi
mov edi, eax
loc_7d7790:
mov al, byte ptr [ecx]
add ecx, 2
mov byte ptr [edx], al
inc edx
dec edi
jne short loc_7d7790
pop edi
loc_7d779c:
mov al, byte ptr [esi + 0Ah]
mov byte ptr [esi + 9], 8
mov cl, al
and eax, 0FFh
shl cl, 3
imul eax, dword ptr [esi]
mov byte ptr [esi + 0Bh], cl
mov dword ptr [esi + 4], eax
loc_7d77b6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
