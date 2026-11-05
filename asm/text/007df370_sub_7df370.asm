.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7df370
public loc_7df39c
public loc_7df3c2
public loc_7df3cc
public loc_7df413
public loc_7df42e
public loc_7df446
public loc_7df44c
public loc_7df474
.text segment byte public use32 'CODE'
sub_7df370:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov cl, byte ptr [eax + 8]
cmp cl, 6
jne near ptr loc_7df413
mov cl, byte ptr [eax + 9]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
cmp cl, 8
mov ecx, eax
jne short loc_7df3c2
test edx, edx
jbe near ptr loc_7df474
mov esi, edx
loc_7df39c:
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
inc eax
inc ecx
dec esi
jne short loc_7df39c
pop esi
pop ebx
ret
loc_7df3c2:
test edx, edx
jbe near ptr loc_7df474
mov esi, edx
loc_7df3cc:
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
inc eax
inc ecx
dec esi
jne short loc_7df3cc
pop esi
pop ebx
ret
loc_7df413:
cmp cl, 4
jne short loc_7df474
mov cl, byte ptr [eax + 9]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 010h]
cmp cl, 8
mov ecx, eax
jne short loc_7df446
test edx, edx
jbe short loc_7df474
mov esi, edx
loc_7df42e:
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
inc eax
inc ecx
dec esi
jne short loc_7df42e
pop esi
pop ebx
ret
loc_7df446:
test edx, edx
jbe short loc_7df474
mov esi, edx
loc_7df44c:
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
mov bl, byte ptr [ecx + 1]
inc eax
inc ecx
or dl, 0FFh
sub dl, bl
mov byte ptr [eax], dl
inc eax
inc ecx
dec esi
jne short loc_7df44c
loc_7df474:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
