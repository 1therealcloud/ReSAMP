.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_711310:near
extern unk_c6a16c:byte
public sub_711390
public loc_7113a0
public loc_7113af
.text segment byte public use32 'CODE'
sub_711390:
mov ecx, dword ptr ds:[unk_c6a16c]
test ecx, ecx
je short loc_7113af
push esi
jmp short loc_7113a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7113a0:
mov esi, dword ptr [ecx + 014h]
call near ptr sub_711310
test esi, esi
mov ecx, esi
jne short loc_7113a0
pop esi
loc_7113af:
ret
.text ends
end
