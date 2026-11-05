.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d77c0
public loc_7d77f1
public loc_7d7810
public loc_7d781a
public loc_7d7859
public loc_7d7877
public loc_7d788b
public loc_7d7891
public loc_7d78b5
.text segment byte public use32 'CODE'
sub_7d77c0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov cl, byte ptr [eax + 8]
mov edx, dword ptr [eax]
cmp cl, 6
jne near ptr loc_7d7859
mov cl, byte ptr [eax + 9]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 4]
add eax, ebx
cmp cl, 8
mov ecx, eax
jne short loc_7d7810
test edx, edx
jbe near ptr loc_7d78b5
mov esi, edx
loc_7d77f1:
mov dl, byte ptr [eax - 1]
dec eax
dec eax
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
mov byte ptr [ecx], bl
dec ecx
dec esi
mov byte ptr [ecx], dl
jne short loc_7d77f1
pop esi
pop ebx
ret
loc_7d7810:
test edx, edx
jbe near ptr loc_7d78b5
mov esi, edx
loc_7d781a:
mov dl, byte ptr [eax - 1]
dec eax
dec eax
mov bl, byte ptr [eax]
dec eax
mov byte ptr [esp + 011h], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
mov byte ptr [ecx], bl
dec ecx
mov byte ptr [ecx], dl
mov dl, byte ptr [esp + 011h]
dec ecx
dec esi
mov byte ptr [ecx], dl
jne short loc_7d781a
pop esi
pop ebx
ret
loc_7d7859:
cmp cl, 4
jne short loc_7d78b5
mov cl, byte ptr [eax + 9]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 4]
add eax, ebx
cmp cl, 8
mov ecx, eax
jne short loc_7d788b
test edx, edx
jbe short loc_7d78b5
mov esi, edx
loc_7d7877:
mov dl, byte ptr [eax - 1]
dec eax
dec eax
dec ecx
dec ecx
dec esi
mov bl, byte ptr [eax]
mov byte ptr [ecx + 1], bl
mov byte ptr [ecx], dl
jne short loc_7d7877
pop esi
pop ebx
ret
loc_7d788b:
test edx, edx
jbe short loc_7d78b5
mov esi, edx
loc_7d7891:
mov dl, byte ptr [eax - 1]
dec eax
dec eax
mov bl, byte ptr [eax]
dec eax
mov byte ptr [esp + 011h], bl
dec ecx
mov bl, byte ptr [eax]
dec eax
mov byte ptr [ecx], bl
dec ecx
mov bl, byte ptr [eax]
mov byte ptr [ecx], bl
dec ecx
mov byte ptr [ecx], dl
mov dl, byte ptr [esp + 011h]
dec ecx
dec esi
mov byte ptr [ecx], dl
jne short loc_7d7891
loc_7d78b5:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
