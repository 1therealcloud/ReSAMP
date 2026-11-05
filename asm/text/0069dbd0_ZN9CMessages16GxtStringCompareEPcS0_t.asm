.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CMessages16GxtStringCompareEPcS0_t
public loc_69dbe4
public loc_69dbed
public loc_69dc00
public loc_69dc07
public loc_69dc1b
public loc_69dc20
public loc_69dc3c
public loc_69dc43
.text segment byte public use32 'CODE'
_ZN9CMessages16GxtStringCompareEPcS0_t:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov bl, byte ptr [edi]
xor ecx, ecx
xor esi, esi
test bl, bl
mov eax, edi
je short loc_69dbed
loc_69dbe4:
mov dl, byte ptr [eax + 1]
inc esi
inc eax
test dl, dl
jne short loc_69dbe4
loc_69dbed:
mov ebp, dword ptr [esp + 018h]
xor edx, edx
cmp byte ptr [ebp], dl
mov eax, ebp
je short loc_69dc07
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69dc00:
inc edx
inc eax
cmp byte ptr [eax], 0
jne short loc_69dc00
loc_69dc07:
cmp si, dx
je short loc_69dc1b
mov ax, word ptr [esp + 01Ch]
cmp si, ax
jb short loc_69dc43
cmp dx, ax
jb short loc_69dc43
loc_69dc1b:
test bl, bl
je short loc_69dc3c
nop
loc_69dc20:
cmp cx, word ptr [esp + 01Ch]
jae short loc_69dc3c
movzx eax, cx
mov dl, byte ptr [eax + edi*1]
cmp dl, byte ptr [eax + ebp*1]
jne short loc_69dc43
inc ecx
movzx eax, cx
cmp byte ptr [eax + edi*1], 0
jne short loc_69dc20
loc_69dc3c:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_69dc43:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
