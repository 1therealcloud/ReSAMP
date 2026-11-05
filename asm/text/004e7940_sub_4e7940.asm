.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public sub_4e7940
public loc_4e7958
.text segment byte public use32 'CODE'
sub_4e7940:
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_4e7958
fild dword ptr [ecx + 0A0h]
fdiv dword ptr [ecx + 0C0h]
jmp near ptr __ftol2
loc_4e7958:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h
.text ends
end
