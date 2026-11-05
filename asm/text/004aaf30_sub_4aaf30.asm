.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4A9130:near
extern g_fxMan:byte
extern sub_4aa030:near
extern sub_4aaad0:near
public sub_4aaf30
public loc_4aaf69
.text segment byte public use32 'CODE'
sub_4aaf30:
sub esp, 014h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 014h], 0
call near ptr sub_4aaad0
test al, al
je short loc_4aaf69
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
mov ecx, offset g_fxMan
call near ptr dummy_4A9130
mov ecx, eax
call near ptr sub_4aa030
test eax, eax
jne short loc_4aaf69
xor al, al
add esp, 014h
ret
loc_4aaf69:
mov al, 1
add esp, 014h
ret
db 090h
.text ends
end
