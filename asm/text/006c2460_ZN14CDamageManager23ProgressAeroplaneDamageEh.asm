.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager23ProgressAeroplaneDamageEh
public loc_6c247b
.text segment byte public use32 'CODE'
_ZN14CDamageManager23ProgressAeroplaneDamageEh:
mov edx, ecx
mov cl, byte ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
sub cl, 0Ch
shl cl, 1
shr eax, cl
and al, 3
cmp al, 2
jne short loc_6c247b
xor al, al
ret 4
loc_6c247b:
push esi
movzx ecx, cl
mov esi, 3
shl esi, cl
push edi
mov edi, dword ptr [edx + 014h]
not esi
and esi, edi
inc al
movzx eax, al
shl eax, cl
pop edi
or esi, eax
mov dword ptr [edx + 014h], esi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
