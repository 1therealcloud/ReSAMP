.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7df260
public loc_7df28a
public loc_7df2ab
public loc_7df2bb
public loc_7df300
public loc_7df319
public loc_7df32c
public loc_7df338
public loc_7df35e
.text segment byte public use32 'CODE'
sub_7df260:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov cl, byte ptr [eax + 8]
cmp cl, 6
jne near ptr loc_7df300
cmp byte ptr [eax + 9], 8
jne short loc_7df2ab
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
test edx, edx
mov ecx, eax
jbe near ptr loc_7df35e
mov esi, edx
loc_7df28a:
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], bl
inc ecx
inc eax
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx], dl
inc ecx
dec esi
jne short loc_7df28a
pop esi
pop ebx
ret
loc_7df2ab:
mov esi, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
test esi, esi
mov ecx, eax
jbe near ptr loc_7df35e
loc_7df2bb:
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 1]
inc eax
mov byte ptr [esp + 011h], bl
inc eax
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx], dl
mov dl, byte ptr [esp + 011h]
inc ecx
mov byte ptr [ecx], dl
inc ecx
dec esi
jne short loc_7df2bb
pop esi
pop ebx
ret
loc_7df300:
cmp cl, 4
jne short loc_7df35e
cmp byte ptr [eax + 9], 8
jne short loc_7df32c
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
test edx, edx
mov ecx, eax
jbe short loc_7df35e
mov esi, edx
loc_7df319:
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 1]
inc eax
mov byte ptr [ecx], bl
inc ecx
inc eax
mov byte ptr [ecx], dl
inc ecx
dec esi
jne short loc_7df319
pop esi
pop ebx
ret
loc_7df32c:
mov esi, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
test esi, esi
mov ecx, eax
jbe short loc_7df35e
loc_7df338:
mov dl, byte ptr [eax]
mov bl, byte ptr [eax + 1]
inc eax
mov byte ptr [esp + 011h], bl
inc eax
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
inc ecx
mov bl, byte ptr [eax]
inc eax
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx], dl
mov dl, byte ptr [esp + 011h]
inc ecx
mov byte ptr [ecx], dl
inc ecx
dec esi
jne short loc_7df338
loc_7df35e:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
