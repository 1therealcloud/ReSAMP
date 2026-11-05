.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4d0190:near
public sub_4d04a0
public loc_4d04b3
public loc_4d04d1
public loc_4d04f4
public loc_4d050f
public loc_4d0518
public loc_4d0531
public loc_4d0543
public loc_4d054f
.text segment byte public use32 'CODE'
sub_4d04a0:
push ebp
push edi
mov edi, dword ptr [ecx + 010h]
movsx ebp, word ptr [edi + 6]
cmp ebp, 1
jg short loc_4d04b3
pop edi
xor al, al
pop ebp
ret
loc_4d04b3:
fld dword ptr [ecx + 0Ch]
push ebx
fcomp dword ptr ds:[fZero]
push esi
xor esi, esi
mov si, word ptr [ecx + 8]
xor bl, bl
fnstsw ax
mov word ptr [ecx + 0Ah], si
test ah, 041h
jp short loc_4d0531
loc_4d04d1:
lea eax, [esi + 1]
movsx edx, ax
cmp edx, ebp
mov word ptr [ecx + 8], ax
jl short loc_4d04f4
mov edx, dword ptr [ecx + 014h]
mov dl, byte ptr [edx + 02Eh]
shr dl, 1
test dl, 1
je short loc_4d054f
mov word ptr [ecx + 8], 0
mov bl, 1
loc_4d04f4:
mov dl, byte ptr [edi + 4]
mov si, word ptr [ecx + 8]
shr dl, 1
test dl, 1
movsx eax, si
je short loc_4d050f
mov edx, dword ptr [edi + 8]
shl eax, 5
add eax, edx
jmp short loc_4d0518
loc_4d050f:
mov edx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*4]
loc_4d0518:
fld dword ptr [eax + 010h]
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_4d04d1
loc_4d0531:
mov ax, word ptr [ecx + 8]
dec ax
mov word ptr [ecx + 0Ah], ax
jns short loc_4d0543
add eax, ebp
mov word ptr [ecx + 0Ah], ax
loc_4d0543:
call near ptr sub_4d0190
pop esi
mov al, bl
pop ebx
pop edi
pop ebp
ret
loc_4d054f:
pop esi
pop ebx
dec eax
pop edi
mov word ptr [ecx + 8], ax
mov dword ptr [ecx + 0Ch], 0
xor al, al
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
