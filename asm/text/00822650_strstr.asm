.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___from_strstr_to_strchr:near
public strstr
public findnext
public loop_start
public in_loop
public not_found
public first_char_found
public two_first_chars_equal
public compare_loop
public strchr_call
public match
public empty_str2
.text segment byte public use32 'CODE'
strstr:
mov ecx, dword ptr [esp + 8]
push edi
push ebx
push esi
mov dl, byte ptr [ecx]
mov edi, dword ptr [esp + 010h]
test dl, dl
je short empty_str2
mov dh, byte ptr [ecx + 1]
test dh, dh
je short strchr_call
findnext:
mov esi, edi
mov ecx, dword ptr [esp + 014h]
mov al, byte ptr [edi]
add esi, 1
cmp al, dl
je short first_char_found
test al, al
je short not_found
loop_start:
mov al, byte ptr [esi]
add esi, 1
in_loop:
cmp al, dl
je short first_char_found
test al, al
jne short loop_start
not_found:
pop esi
pop ebx
pop edi
xor eax, eax
ret
first_char_found:
mov al, byte ptr [esi]
add esi, 1
cmp al, dh
jne short in_loop
two_first_chars_equal:
lea edi, [esi - 1]
compare_loop:
mov ah, byte ptr [ecx + 2]
test ah, ah
je short match
mov al, byte ptr [esi]
add esi, 2
cmp al, ah
jne short findnext
mov al, byte ptr [ecx + 3]
test al, al
je short match
mov ah, byte ptr [esi - 1]
add ecx, 2
cmp al, ah
je short compare_loop
jmp short findnext
strchr_call:
xor eax, eax
pop esi
pop ebx
pop edi
mov al, dl
jmp near ptr ___from_strstr_to_strchr
match:
lea eax, [edi - 1]
pop esi
pop ebx
pop edi
ret
empty_str2:
mov eax, edi
pop esi
pop ebx
pop edi
ret
.text ends
end
