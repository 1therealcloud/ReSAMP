.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d78c0
public loc_7d78e9
public loc_7d78fe
public loc_7d7904
public loc_7d7925
public loc_7d7941
public loc_7d7959
public loc_7d7963
public loc_7d7981
.text segment byte public use32 'CODE'
sub_7d78c0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov cl, byte ptr [eax + 8]
mov edx, dword ptr [eax]
cmp cl, 6
jne short loc_7d7925
mov cl, byte ptr [eax + 9]
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 4]
add eax, esi
cmp cl, 8
jne short loc_7d78fe
test edx, edx
jbe near ptr loc_7d7981
loc_7d78e9:
mov bl, byte ptr [eax - 1]
dec eax
or cl, 0FFh
sub eax, 3
sub cl, bl
dec edx
mov byte ptr [eax + 3], cl
jne short loc_7d78e9
pop esi
pop ebx
ret
loc_7d78fe:
test edx, edx
jbe short loc_7d7981
mov esi, edx
loc_7d7904:
mov bl, byte ptr [eax - 1]
dec eax
or dl, 0FFh
mov ecx, eax
sub dl, bl
dec eax
mov byte ptr [ecx], dl
or dl, 0FFh
mov bl, byte ptr [eax]
sub eax, 6
sub dl, bl
dec esi
mov byte ptr [ecx - 1], dl
jne short loc_7d7904
pop esi
pop ebx
ret
loc_7d7925:
cmp cl, 4
jne short loc_7d7981
mov cl, byte ptr [eax + 9]
mov eax, dword ptr [eax + 4]
cmp cl, 8
jne short loc_7d7959
add eax, dword ptr [esp + 010h]
test edx, edx
mov ecx, eax
jbe short loc_7d7981
mov esi, edx
loc_7d7941:
mov bl, byte ptr [eax - 1]
dec eax
or dl, 0FFh
dec ecx
sub dl, bl
dec eax
mov byte ptr [ecx], dl
dec ecx
mov dl, byte ptr [eax]
dec esi
mov byte ptr [ecx], dl
jne short loc_7d7941
pop esi
pop ebx
ret
loc_7d7959:
add eax, dword ptr [esp + 010h]
test edx, edx
jbe short loc_7d7981
mov esi, edx
loc_7d7963:
mov bl, byte ptr [eax - 1]
dec eax
or dl, 0FFh
mov ecx, eax
sub dl, bl
dec eax
mov byte ptr [ecx], dl
or dl, 0FFh
mov bl, byte ptr [eax]
sub eax, 2
sub dl, bl
dec esi
mov byte ptr [ecx - 1], dl
jne short loc_7d7963
loc_7d7981:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
