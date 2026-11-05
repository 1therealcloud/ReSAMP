.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1520
public loc_7d155c
public loc_7d158f
public loc_7d1595
public loc_7d15ae
public loc_7d15c8
public loc_7d15da
public loc_7d160a
public loc_7d1610
public loc_7d1640
public loc_7d165c
public loc_7d167d
public loc_7d169f
public loc_7d16a5
public loc_7d16b0
public loc_7d16c7
public loc_7d16dd
public loc_7d16f1
public loc_7d16f7
public loc_7d170b
public loc_7d1722
.text segment byte public use32 'CODE'
sub_7d1520:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
mov dl, byte ptr [ebp + 0Ah]
push edi
mov edi, dword ptr [ebp]
cmp dl, 4
mov eax, esi
mov ecx, esi
jne near ptr loc_7d165c
mov dl, byte ptr [ebp + 9]
cmp dl, 8
mov dl, byte ptr [esp + 018h]
jne short loc_7d15c8
test dl, dl
jns short loc_7d158f
cmp edi, 1
lea edx, [esi + 3]
lea eax, [esi + 4]
jbe short loc_7d15ae
lea esi, [edi - 1]
loc_7d155c:
mov cl, byte ptr [eax]
mov byte ptr [edx], cl
mov cl, byte ptr [eax + 1]
inc edx
inc eax
mov byte ptr [edx], cl
mov cl, byte ptr [eax + 1]
inc edx
inc eax
add eax, 2
mov byte ptr [edx], cl
inc edx
dec esi
jne short loc_7d155c
lea eax, [edi + edi*2]
pop edi
mov dword ptr [ebp + 4], eax
mov al, byte ptr [ebp + 8]
and al, 0FBh
mov byte ptr [ebp + 0Bh], 018h
mov byte ptr [ebp + 0Ah], 3
mov byte ptr [ebp + 8], al
pop esi
pop ebp
ret
loc_7d158f:
test edi, edi
jbe short loc_7d15ae
mov esi, edi
loc_7d1595:
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
inc eax
dec esi
jne short loc_7d1595
loc_7d15ae:
lea eax, [edi + edi*2]
pop edi
mov dword ptr [ebp + 4], eax
mov al, byte ptr [ebp + 8]
and al, 0FBh
mov byte ptr [ebp + 0Bh], 018h
mov byte ptr [ebp + 0Ah], 3
mov byte ptr [ebp + 8], al
pop esi
pop ebp
ret
loc_7d15c8:
test dl, dl
jns short loc_7d160a
cmp edi, 1
lea edx, [esi + 8]
lea eax, [esi + 6]
jbe short loc_7d1640
lea esi, [edi - 1]
loc_7d15da:
mov cl, byte ptr [edx]
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
add edx, 3
mov byte ptr [eax], cl
inc eax
dec esi
jne short loc_7d15da
jmp short loc_7d1640
loc_7d160a:
test edi, edi
jbe short loc_7d1640
mov esi, edi
loc_7d1610:
mov dl, byte ptr [eax + 2]
add eax, 2
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
inc eax
dec esi
jne short loc_7d1610
loc_7d1640:
lea eax, [edi + edi*2]
pop edi
add eax, eax
mov byte ptr [ebp + 0Bh], 030h
mov dword ptr [ebp + 4], eax
mov al, byte ptr [ebp + 8]
and al, 0FBh
mov byte ptr [ebp + 0Ah], 3
mov byte ptr [ebp + 8], al
pop esi
pop ebp
ret
loc_7d165c:
cmp dl, 2
jne near ptr loc_7d1722
push ebx
mov bl, byte ptr [ebp + 9]
mov dl, 8
db 03Ah,0DAh ; cmp bl, dl
jne short loc_7d16c7
mov bl, byte ptr [esp + 01Ch]
test bl, bl
jns short loc_7d169f
test edi, edi
jbe short loc_7d16b0
mov esi, edi
loc_7d167d:
mov bl, byte ptr [eax]
add eax, 2
mov byte ptr [ecx], bl
inc ecx
dec esi
jne short loc_7d167d
mov al, byte ptr [ebp + 8]
mov dword ptr [ebp + 4], edi
pop ebx
and al, 0FBh
pop edi
mov byte ptr [ebp + 0Bh], dl
mov byte ptr [ebp + 0Ah], 1
mov byte ptr [ebp + 8], al
pop esi
pop ebp
ret
loc_7d169f:
test edi, edi
jbe short loc_7d16b0
mov esi, edi
loc_7d16a5:
mov bl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], bl
inc ecx
inc eax
dec esi
jne short loc_7d16a5
loc_7d16b0:
mov al, byte ptr [ebp + 8]
mov dword ptr [ebp + 4], edi
pop ebx
and al, 0FBh
pop edi
mov byte ptr [ebp + 0Bh], dl
mov byte ptr [ebp + 0Ah], 1
mov byte ptr [ebp + 8], al
pop esi
pop ebp
ret
loc_7d16c7:
mov dl, byte ptr [esp + 01Ch]
test dl, dl
jns short loc_7d16f1
cmp edi, 1
lea edx, [esi + 4]
lea eax, [esi + 2]
jbe short loc_7d170b
lea esi, [edi - 1]
loc_7d16dd:
mov cl, byte ptr [edx]
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 1]
inc eax
inc edx
add edx, 3
mov byte ptr [eax], cl
inc eax
dec esi
jne short loc_7d16dd
jmp short loc_7d170b
loc_7d16f1:
test edi, edi
jbe short loc_7d170b
mov esi, edi
loc_7d16f7:
mov dl, byte ptr [eax + 2]
add eax, 2
mov byte ptr [ecx], dl
inc ecx
mov dl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], dl
inc ecx
inc eax
dec esi
jne short loc_7d16f7
loc_7d170b:
lea eax, [edi + edi*1]
mov byte ptr [ebp + 0Bh], 010h
mov dword ptr [ebp + 4], eax
mov al, byte ptr [ebp + 8]
and al, 0FBh
mov byte ptr [ebp + 0Ah], 1
pop ebx
mov byte ptr [ebp + 8], al
loc_7d1722:
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
