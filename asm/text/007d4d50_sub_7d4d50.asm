.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_7d4d50
public loc_7d4d92
.text segment byte public use32 'CODE'
sub_7d4d50:
mov eax, dword ptr [esp + 4]
xor edx, edx
sub esp, 8
cmp eax, edx
je short loc_7d4d92
mov ecx, dword ptr [esp + 010h]
cmp ecx, edx
je short loc_7d4d92
mov al, byte ptr [ecx + 8]
test al, al
jns short loc_7d4d92
mov eax, dword ptr [ecx + 070h]
cmp eax, edx
je short loc_7d4d92
mov ecx, dword ptr [ecx + 074h]
mov dword ptr [esp + 4], edx
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DFh,06Ch,024h,00h ; fild qword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], edx
db 0DAh,074h,024h,00h ; fidiv dword ptr [esp]
add esp, 8
ret
loc_7d4d92:
fld dword ptr ds:[fZero]
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
