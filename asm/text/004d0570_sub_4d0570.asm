.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4d0350:near
extern unk_859044:byte
public sub_4d0570
public loc_4d0585
public loc_4d05a3
public loc_4d05c6
public loc_4d05e1
public loc_4d05ea
public loc_4d0612
public loc_4d0624
public loc_4d0631
.text segment byte public use32 'CODE'
sub_4d0570:
push ecx
push ebp
push edi
mov edi, dword ptr [ecx + 010h]
movsx ebp, word ptr [edi + 6]
cmp ebp, 1
jg short loc_4d0585
pop edi
xor al, al
pop ebp
pop ecx
ret
loc_4d0585:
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
jp short loc_4d0612
loc_4d05a3:
lea eax, [esi + 1]
movsx edx, ax
cmp edx, ebp
mov word ptr [ecx + 8], ax
jl short loc_4d05c6
mov edx, dword ptr [ecx + 014h]
mov dl, byte ptr [edx + 02Eh]
shr dl, 1
test dl, 1
je short loc_4d0631
mov word ptr [ecx + 8], 0
mov bl, 1
loc_4d05c6:
mov dl, byte ptr [edi + 4]
mov si, word ptr [ecx + 8]
shr dl, 1
test dl, 1
movsx eax, si
je short loc_4d05e1
mov edx, dword ptr [edi + 8]
shl eax, 4
add eax, edx
jmp short loc_4d05ea
loc_4d05e1:
mov edx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*2]
loc_4d05ea:
movsx eax, word ptr [eax + 8]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859044]
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_4d05a3
loc_4d0612:
mov ax, word ptr [ecx + 8]
dec ax
mov word ptr [ecx + 0Ah], ax
jns short loc_4d0624
add eax, ebp
mov word ptr [ecx + 0Ah], ax
loc_4d0624:
call near ptr sub_4d0350
pop esi
mov al, bl
pop ebx
pop edi
pop ebp
pop ecx
ret
loc_4d0631:
pop esi
pop ebx
dec eax
pop edi
mov word ptr [ecx + 8], ax
mov dword ptr [ecx + 0Ch], 0
xor al, al
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
