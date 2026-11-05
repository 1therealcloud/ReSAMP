.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f5d80:near
public sub_6946a0
public loc_6946b3
public loc_6946b6
.text segment byte public use32 'CODE'
sub_6946a0:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [edx + 014h]
sub esp, 0Ch
test eax, eax
je short loc_6946b3
add eax, 030h
jmp short loc_6946b6
loc_6946b3:
lea eax, [edx + 4]
loc_6946b6:
fld dword ptr [eax]
mov edx, dword ptr [esp + 010h]
fadd dword ptr [ecx + 4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 0Ch]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 018h]
push eax
push ecx
push edx
fstp dword ptr [esp + 014h]
call near ptr sub_5f5d80
add esp, 018h
ret 0Ch
db 090h,090h,090h
.text ends
end
