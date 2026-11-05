.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_4CFB90
public loc_4cfba3
public loc_4cfbc1
public loc_4cfbe4
public loc_4cfbff
public loc_4cfc08
public loc_4cfc21
public loc_4cfc33
public loc_4cfc3a
.text segment byte public use32 'CODE'
_sub_4CFB90:
push ebp
push edi
mov edi, dword ptr [ecx + 010h]
movsx ebp, word ptr [edi + 6]
cmp ebp, 1
jg short loc_4cfba3
pop edi
xor al, al
pop ebp
ret
loc_4cfba3:
fld dword ptr [ecx + 0Ch]
push ebx
fcomp dword ptr ds:[fZero]
push esi
xor esi, esi
mov si, word ptr [ecx + 8]
xor dl, dl
fnstsw ax
mov word ptr [ecx + 0Ah], si
test ah, 041h
jp short loc_4cfc21
loc_4cfbc1:
lea eax, [esi + 1]
movsx esi, ax
cmp esi, ebp
mov word ptr [ecx + 8], ax
jl short loc_4cfbe4
mov edx, dword ptr [ecx + 014h]
mov dl, byte ptr [edx + 02Eh]
shr dl, 1
test dl, 1
je short loc_4cfc3a
mov word ptr [ecx + 8], 0
mov dl, 1
loc_4cfbe4:
mov bl, byte ptr [edi + 4]
mov si, word ptr [ecx + 8]
shr bl, 1
test bl, 1
movsx eax, si
je short loc_4cfbff
mov ebx, dword ptr [edi + 8]
shl eax, 5
add eax, ebx
jmp short loc_4cfc08
loc_4cfbff:
mov ebx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
lea eax, [ebx + eax*4]
loc_4cfc08:
fld dword ptr [eax + 010h]
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_4cfbc1
loc_4cfc21:
mov ax, word ptr [ecx + 8]
dec ax
mov word ptr [ecx + 0Ah], ax
jns short loc_4cfc33
add eax, ebp
mov word ptr [ecx + 0Ah], ax
loc_4cfc33:
pop esi
pop ebx
pop edi
mov al, dl
pop ebp
ret
loc_4cfc3a:
pop esi
pop ebx
dec eax
pop edi
mov word ptr [ecx + 8], ax
mov dword ptr [ecx + 0Ch], 0
xor al, al
pop ebp
ret
db 090h,090h,090h
.text ends
end
