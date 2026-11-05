.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
public _ZN14CDamageManager19ProgressPanelDamageEh
public loc_6c23f2
public loc_6c2402
public loc_6c240e
public loc_6c2412
.text segment byte public use32 'CODE'
_ZN14CDamageManager19ProgressPanelDamageEh:
mov al, byte ptr [esp + 4]
push ebx
push esi
mov esi, ecx
mov ebx, dword ptr [esi + 014h]
mov cl, al
shl cl, 2
shr ebx, cl
mov byte ptr [esp + 0Ch], cl
and bl, 0Fh
cmp bl, 2
jne short loc_6c2402
cmp al, 4
jne short loc_6c23f2
call near ptr _rand
test al, 1
je short loc_6c240e
pop esi
xor al, al
pop ebx
ret 4
loc_6c23f2:
call near ptr _rand
test al, 7
je short loc_6c240e
pop esi
xor al, al
pop ebx
ret 4
loc_6c2402:
cmp bl, 3
jne short loc_6c2412
pop esi
xor al, al
pop ebx
ret 4
loc_6c240e:
mov cl, byte ptr [esp + 0Ch]
loc_6c2412:
movzx ecx, cl
inc bl
movzx eax, bl
mov ebx, dword ptr [esi + 014h]
mov edx, 0Fh
shl edx, cl
shl eax, cl
not edx
and edx, ebx
or eax, edx
mov dword ptr [esi + 014h], eax
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
