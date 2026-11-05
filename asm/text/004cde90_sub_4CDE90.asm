.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isdigit:near
extern _islower:near
public _sub_4CDE90
public loc_4cdea0
public loc_4cdeab
public loc_4cdec4
public loc_4cdedb
public loc_4cdeef
public loc_4cdf09
public loc_4cdf0f
public loc_4cdf14
public loc_4cdf1f
public loc_4cdf25
.text segment byte public use32 'CODE'
_sub_4CDE90:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 010h]
jmp short loc_4cdea0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4cdea0:
mov bl, byte ptr [edi]
test bl, bl
jne short loc_4cdeab
cmp byte ptr [esi], 0
je short loc_4cdf1f
loc_4cdeab:
mov al, byte ptr [esi]
movzx ecx, bl
push ecx
mov byte ptr [esp + 014h], al
call near ptr _islower
add esp, 4
test eax, eax
je short loc_4cdec4
add bl, 0E0h
loc_4cdec4:
movzx edx, byte ptr [esp + 010h]
push edx
call near ptr _islower
add esp, 4
test eax, eax
je short loc_4cdedb
add byte ptr [esp + 010h], 0E0h
loc_4cdedb:
movzx eax, bl
push eax
call near ptr _isdigit
add esp, 4
test eax, eax
jne short loc_4cdeef
test bl, bl
jne short loc_4cdf09
loc_4cdeef:
movzx ecx, byte ptr [esp + 010h]
push ecx
call near ptr _isdigit
add esp, 4
test eax, eax
jne short loc_4cdf0f
mov al, byte ptr [esp + 010h]
test al, al
je short loc_4cdf0f
loc_4cdf09:
cmp bl, byte ptr [esp + 010h]
jne short loc_4cdf25
loc_4cdf0f:
test bl, bl
je short loc_4cdf14
inc edi
loc_4cdf14:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_4cdea0
inc esi
jmp short loc_4cdea0
loc_4cdf1f:
pop edi
pop esi
mov al, 1
pop ebx
ret
loc_4cdf25:
pop edi
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
