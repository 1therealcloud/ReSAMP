.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4D1150:near
extern _sub_72F500:near
public _sub_4CF800
public loc_4cf812
public loc_4cf840
public loc_4cf859
public loc_4cf862
public loc_4cf870
public loc_4cf880
public loc_4cf88c
.text segment byte public use32 'CODE'
_sub_4CF800:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
xor bl, bl
test eax, eax
jne short loc_4cf812
pop esi
xor al, al
pop ebx
ret
loc_4cf812:
mov cl, byte ptr [eax + 4]
shr cl, 3
test cl, 1
push ebp
push edi
je short loc_4cf862
mov ebp, dword ptr [eax + 8]
test ebp, ebp
je short loc_4cf88c
push ebp
call near ptr _sub_72F500
add esp, 4
cmp ebp, eax
je short loc_4cf88c
xor edx, edx
cmp word ptr [esi + 8], dx
jle short loc_4cf859
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4cf840:
mov ecx, dword ptr [esi + 4]
lea ecx, [edi + ecx*1 + 8]
mov ebx, eax
sub ebx, ebp
add dword ptr [ecx], ebx
movsx ecx, word ptr [esi + 8]
inc edx
add edi, 0Ch
cmp edx, ecx
jl short loc_4cf840
loc_4cf859:
pop edi
pop ebp
mov bl, 1
pop esi
mov al, bl
pop ebx
ret
loc_4cf862:
xor edi, edi
cmp word ptr [esi + 8], di
jle short loc_4cf88c
xor ebp, ebp
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4cf870:
mov ecx, dword ptr [esi + 4]
add ecx, ebp
call near ptr _sub_4D1150
test al, al
je short loc_4cf880
mov bl, 1
loc_4cf880:
movsx edx, word ptr [esi + 8]
inc edi
add ebp, 0Ch
cmp edi, edx
jl short loc_4cf870
loc_4cf88c:
pop edi
pop ebp
pop esi
mov al, bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
