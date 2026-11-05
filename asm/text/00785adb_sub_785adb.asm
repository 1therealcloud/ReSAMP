.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_785adb
public loc_785b0b
public loc_785b0e
.text segment byte public use32 'CODE'
sub_785adb:
mov eax, dword ptr [esp + 4]
and eax, 0FF000000h
cmp eax, 012000000h
je short loc_785b0b
cmp eax, 013000000h
je short loc_785b0b
cmp eax, 014000000h
je short loc_785b0b
cmp eax, 015000000h
je short loc_785b0b
cmp eax, 016000000h
je short loc_785b0b
xor eax, eax
jmp short loc_785b0e
loc_785b0b:
xor eax, eax
inc eax
loc_785b0e:
ret 4
.text ends
end
