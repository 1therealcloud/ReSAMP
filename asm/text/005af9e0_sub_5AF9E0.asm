.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5AF9E0
public loc_5af9f0
public loc_5afa14
public loc_5afa19
.text segment byte public use32 'CODE'
_sub_5AF9E0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [esp + 010h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5af9f0:
mov dl, byte ptr [eax]
mov bl, byte ptr [esi]
mov cl, dl
db 03Ah,0D3h ; cmp dl, bl
jne short loc_5afa19
test cl, cl
je short loc_5afa14
mov dl, byte ptr [eax + 1]
mov bl, byte ptr [esi + 1]
mov cl, dl
db 03Ah,0D3h ; cmp dl, bl
jne short loc_5afa19
add eax, 2
add esi, 2
test cl, cl
jne short loc_5af9f0
loc_5afa14:
pop esi
xor eax, eax
pop ebx
ret
loc_5afa19:
sbb eax, eax
pop esi
sbb eax, -1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
