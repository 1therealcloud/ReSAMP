.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72F500:near
public _sub_4D1150
public loc_4d117b
.text segment byte public use32 'CODE'
_sub_4D1150:
push esi
mov esi, ecx
mov al, byte ptr [esi + 4]
shr al, 3
test al, 1
jne short loc_4d117b
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4d117b
push eax
call near ptr _sub_72F500
mov ecx, dword ptr [esi + 8]
add esp, 4
cmp eax, ecx
je short loc_4d117b
mov dword ptr [esi + 8], eax
mov al, 1
pop esi
ret
loc_4d117b:
xor al, al
pop esi
ret
db 090h
.text ends
end
