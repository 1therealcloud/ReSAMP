.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK10CPlaceable12IsWithinAreaEffff
public loc_54f20f
public loc_54f212
public loc_54f245
public loc_54f264
public loc_54f2a8
.text segment byte public use32 'CODE'
_ZNK10CPlaceable12IsWithinAreaEffff:
mov eax, dword ptr [ecx + 014h]
sub esp, 0Ch
test eax, eax
je short loc_54f20f
add eax, 030h
jmp short loc_54f212
loc_54f20f:
lea eax, [ecx + 4]
loc_54f212:
fld dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fcomp dword ptr [esp + 018h]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fnstsw ax
mov dword ptr [esp + 4], edx
test ah, 041h
jne short loc_54f245
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 010h], ecx
loc_54f245:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_54f264
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 014h], edx
loc_54f264:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_54f2a8
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_54f2a8
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne short loc_54f2a8
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_54f2a8
mov al, 1
add esp, 0Ch
ret 010h
loc_54f2a8:
xor al, al
add esp, 0Ch
ret 010h
.text ends
end
