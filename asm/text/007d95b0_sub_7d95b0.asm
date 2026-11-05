.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d95b0
public loc_7d95d5
public loc_7d95e5
public loc_7d95fa
public loc_7d960a
public loc_7d9636
public loc_7d964a
public loc_7d96c1
public loc_7d96d1
public loc_7d9700
public loc_7d9714
public loc_7d978b
public loc_7d979b
public loc_7d97b3
public loc_7d97c7
public loc_7d97f6
public loc_7d9817
public loc_7d98cb
public loc_7d98e3
public loc_7d991c
public loc_7d9925
public loc_7d993b
public loc_7d9950
public loc_7d9977
public loc_7d9980
.text segment byte public use32 'CODE'
sub_7d95b0:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [esp + 024h]
push edi
mov al, byte ptr [ebp + 9]
mov ecx, dword ptr [ebp]
mov edi, dword ptr [esp + 024h]
cmp al, 8
mov dword ptr [esp + 014h], ecx
ja short loc_7d95d5
test edi, edi
jne short loc_7d95e5
loc_7d95d5:
cmp al, 010h
db 0Fh,085h,09Ah,03h,00h,00h ; jne 0x7d9977
test esi, esi
db 0Fh,084h,092h,03h,00h,00h ; je 0x7d9977
loc_7d95e5:
xor edx, edx
mov dl, byte ptr [ebp + 8]
cmp edx, 6
db 0Fh,087h,084h,03h,00h,00h ; ja 0x7d9977
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7d9980]
dd offset loc_7d9980
loc_7d95fa:
cmp al, 8
mov eax, dword ptr [esp + 020h]
jne short loc_7d9636
test ecx, ecx
jbe near ptr loc_7d9977
loc_7d960a:
xor edx, edx
mov dl, byte ptr [eax]
inc eax
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 1], dl
xor edx, edx
mov dl, byte ptr [eax]
inc eax
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 1], dl
xor edx, edx
mov dl, byte ptr [eax]
inc eax
dec ecx
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 1], dl
jne short loc_7d960a
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d9636:
test ecx, ecx
jbe near ptr loc_7d9977
mov edx, dword ptr [esp + 02Ch]
mov edi, ecx
and edx, 0FFh
loc_7d964a:
xor ecx, ecx
mov cl, byte ptr [eax + 1]
add eax, 2
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 2]
add eax, 2
add eax, 2
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 5], cl
mov byte ptr [eax - 6], bl
xor ecx, ecx
mov cl, byte ptr [eax - 3]
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 4]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 3], cl
mov byte ptr [eax - 4], bl
xor ecx, ecx
mov cl, byte ptr [eax - 1]
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 2]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 1], cl
mov byte ptr [eax - 2], bl
dec edi
jne short loc_7d964a
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d96c1:
cmp al, 8
mov eax, dword ptr [esp + 020h]
jne short loc_7d9700
test ecx, ecx
jbe near ptr loc_7d9977
loc_7d96d1:
xor edx, edx
mov dl, byte ptr [eax]
inc eax
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 1], dl
xor edx, edx
mov dl, byte ptr [eax]
inc eax
add eax, 2
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 3], dl
xor edx, edx
mov dl, byte ptr [eax - 2]
dec ecx
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 2], dl
jne short loc_7d96d1
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d9700:
test ecx, ecx
jbe near ptr loc_7d9977
mov edx, dword ptr [esp + 02Ch]
mov edi, ecx
and edx, 0FFh
loc_7d9714:
xor ecx, ecx
mov cl, byte ptr [eax + 1]
add eax, 2
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 2]
add eax, 2
add eax, 4
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 7], cl
mov byte ptr [eax - 8], bl
xor ecx, ecx
mov cl, byte ptr [eax - 5]
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 6]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 5], cl
mov byte ptr [eax - 6], bl
xor ecx, ecx
mov cl, byte ptr [eax - 3]
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 4]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 3], cl
mov byte ptr [eax - 4], bl
dec edi
jne short loc_7d9714
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d978b:
cmp al, 8
mov eax, dword ptr [esp + 020h]
jne short loc_7d97b3
test ecx, ecx
jbe near ptr loc_7d9977
loc_7d979b:
xor edx, edx
mov dl, byte ptr [eax]
add eax, 2
dec ecx
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 2], dl
jne short loc_7d979b
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d97b3:
test ecx, ecx
jbe near ptr loc_7d9977
mov edx, dword ptr [esp + 02Ch]
mov edi, ecx
and edx, 0FFh
loc_7d97c7:
xor ecx, ecx
mov cl, byte ptr [eax + 1]
add eax, 4
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 4]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 3], cl
mov byte ptr [eax - 4], bl
dec edi
jne short loc_7d97c7
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d97f6:
cmp al, 2
mov eax, dword ptr [esp + 020h]
jne near ptr loc_7d98cb
test ecx, ecx
mov dword ptr [esp + 024h], eax
jbe near ptr loc_7d98cb
dec ecx
shr ecx, 2
inc ecx
mov dword ptr [esp + 010h], ecx
loc_7d9817:
xor edx, edx
mov dl, byte ptr [eax]
mov eax, edx
and edx, 0Ch
mov ebp, edx
mov ecx, eax
lea ebx, [edx*4]
mov esi, eax
or ebx, edx
and eax, 3
shl ebx, 2
sar ebp, 2
or ebx, ebp
and esi, 030h
or ebx, edx
and ecx, 0C0h
mov dl, byte ptr [ebx + edi*1]
lea ebx, [eax*4]
or ebx, eax
and dl, 0CFh
shl ebx, 2
or ebx, eax
shl ebx, 2
or ebx, eax
mov al, byte ptr [ebx + edi*1]
lea ebx, [esi*4]
shr al, 2
or dl, al
mov eax, esi
sar eax, 2
or eax, esi
sar eax, 2
or eax, ebx
or eax, esi
shr dl, 2
mov al, byte ptr [eax + edi*1]
and al, 0C3h
or dl, al
mov eax, ecx
sar eax, 2
or eax, ecx
sar eax, 2
or eax, ecx
sar eax, 2
or eax, ecx
shr dl, 2
mov cl, byte ptr [eax + edi*1]
mov eax, dword ptr [esp + 024h]
and cl, 0C0h
or dl, cl
mov ecx, dword ptr [esp + 010h]
mov byte ptr [eax], dl
inc eax
dec ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 010h], ecx
jne near ptr loc_7d9817
mov esi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
loc_7d98cb:
mov dl, byte ptr [ebp + 9]
cmp dl, 4
jne short loc_7d991c
test ecx, ecx
mov edx, eax
jbe near ptr loc_7d9977
lea esi, [ecx - 1]
shr esi, 1
inc esi
loc_7d98e3:
xor eax, eax
mov al, byte ptr [edx]
mov ecx, eax
and eax, 0Fh
and ecx, 0F0h
mov ebx, ecx
sar ebx, 4
or ebx, ecx
mov cl, byte ptr [ebx + edi*1]
mov ebx, eax
shl ebx, 4
or ebx, eax
and cl, 0F0h
mov al, byte ptr [ebx + edi*1]
shr al, 4
or cl, al
mov byte ptr [edx], cl
inc edx
dec esi
jne short loc_7d98e3
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d991c:
cmp dl, 8
jne short loc_7d993b
test ecx, ecx
jbe short loc_7d9977
loc_7d9925:
xor edx, edx
mov dl, byte ptr [eax]
inc eax
dec ecx
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 1], dl
jne short loc_7d9925
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7d993b:
cmp dl, 010h
jne short loc_7d9977
test ecx, ecx
jbe short loc_7d9977
mov edx, dword ptr [esp + 02Ch]
mov edi, ecx
and edx, 0FFh
loc_7d9950:
xor ecx, ecx
mov cl, byte ptr [eax + 1]
add eax, 2
mov ebx, ecx
mov cl, dl
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [eax - 2]
mov ebx, dword ptr [esi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [eax - 1], cl
mov byte ptr [eax - 2], bl
dec edi
jne short loc_7d9950
loc_7d9977:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
nop
loc_7d9980:
dd offset loc_7d97f6
dd offset loc_7d9977
dd offset loc_7d95fa
dd offset loc_7d9977
dd offset loc_7d978b
dd offset loc_7d9977
dd offset loc_7d96c1
nop
nop
nop
nop
.text ends
end
