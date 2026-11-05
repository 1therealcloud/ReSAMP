.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64e740:near
public sub_646f40
public loc_646f71
public loc_646f74
.text segment byte public use32 'CODE'
sub_646f40:
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
push ecx
push edx
lea eax, [esp + 018h]
push eax
call near ptr sub_64e740
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax + 014h]
add esp, 0Ch
test ecx, ecx
pop esi
je short loc_646f71
lea eax, [ecx + 030h]
jmp short loc_646f74
loc_646f71:
add eax, 4
loc_646f74:
mov edx, dword ptr [eax]
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 4]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
mov edx, dword ptr [eax + 8]
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], ecx
fsub dword ptr [esp + 4]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 8], edx
fsub dword ptr [esp + 8]
fstp dword ptr [esp + 014h]
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 014h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 0Ch]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
fstp dword ptr [eax]
fld dword ptr [esp + 4]
fadd st(0), st(2)
fstp dword ptr [eax + 4]
fld dword ptr [esp + 8]
fadd st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
add esp, 018h
ret 4
db 090h,090h
.text ends
end
