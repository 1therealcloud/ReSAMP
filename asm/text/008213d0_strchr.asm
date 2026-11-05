.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public strchr
public ___from_strstr_to_strchr
public str_misaligned
public main_loop_start
public main_loop
public retnull
public retnull_bx
public chr_is_found
public loc_821472
public loc_821479
public loc_821480
public loc_821487
.text segment byte public use32 'CODE'
strchr:
xor eax, eax
mov al, byte ptr [esp + 8]
___from_strstr_to_strchr:
push ebx
mov ebx, eax
shl eax, 8
mov edx, dword ptr [esp + 8]
test edx, 3
je short main_loop_start
str_misaligned:
mov cl, byte ptr [edx]
add edx, 1
cmp cl, bl
db 074h,0CFh ; je 0x8213c0
test cl, cl
je short retnull_bx
test edx, 3
jne short str_misaligned
main_loop_start:
or ebx, eax
push edi
mov eax, ebx
shl ebx, 010h
push esi
or ebx, eax
main_loop:
mov ecx, dword ptr [edx]
mov edi, 07EFEFEFFh
mov eax, ecx
mov esi, edi
xor ecx, ebx
add esi, eax
add edi, ecx
xor ecx, 0FFFFFFFFh
xor eax, 0FFFFFFFFh
xor ecx, edi
xor eax, esi
add edx, 4
and ecx, 081010100h
jne short chr_is_found
and eax, 081010100h
je short main_loop
and eax, 01010100h
jne short retnull
and esi, 080000000h
jne short main_loop
retnull:
pop esi
pop edi
retnull_bx:
pop ebx
xor eax, eax
ret
chr_is_found:
mov eax, dword ptr [edx - 4]
cmp al, bl
je short loc_821487
test al, al
je short retnull
cmp ah, bl
je short loc_821480
test ah, ah
je short retnull
shr eax, 010h
cmp al, bl
je short loc_821479
test al, al
je short retnull
cmp ah, bl
je short loc_821472
test ah, ah
je short retnull
jmp short main_loop
loc_821472:
pop esi
pop edi
lea eax, [edx - 1]
pop ebx
ret
loc_821479:
lea eax, [edx - 2]
pop esi
pop edi
pop ebx
ret
loc_821480:
lea eax, [edx - 3]
pop esi
pop edi
pop ebx
ret
loc_821487:
lea eax, [edx - 4]
pop esi
pop edi
pop ebx
ret
db 0CCh,0CCh
.text ends
end
