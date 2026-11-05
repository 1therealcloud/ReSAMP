.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_646cf0
public loc_646d03
public loc_646d17
public loc_646d28
public loc_646d2c
public loc_646d30
public loc_646d32
public loc_646d45
public loc_646d54
public loc_646d58
.text segment byte public use32 'CODE'
sub_646cf0:
mov eax, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,058h ; ja 0x646d54
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x646d58]
dd offset loc_646d58
loc_646d03:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 0486h], 1
je short loc_646d17
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [ecx], 1
loc_646d17:
test byte ptr [eax + 0487h], 1
je short loc_646d54
mov edx, dword ptr [esp + 010h]
mov byte ptr [edx], 1
ret
loc_646d28:
mov cl, 2
jmp short loc_646d32
loc_646d2c:
mov cl, 4
jmp short loc_646d32
loc_646d30:
mov cl, 8
loc_646d32:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 0486h], cl
je short loc_646d45
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [edx], 1
loc_646d45:
test byte ptr [eax + 0487h], cl
je short loc_646d54
mov eax, dword ptr [esp + 010h]
mov byte ptr [eax], 1
loc_646d54:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_646d58:
dd offset loc_646d2c
dd offset loc_646d30
dd offset loc_646d03
dd offset loc_646d28
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
