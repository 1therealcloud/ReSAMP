.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK10CPlaceable12IsWithinAreaEffffff
public loc_54f2bf
public loc_54f2c2
public loc_54f2f5
public loc_54f314
public loc_54f333
public loc_54f395
.text segment byte public use32 'CODE'
_ZNK10CPlaceable12IsWithinAreaEffffff:
mov eax, dword ptr [ecx + 014h]
sub esp, 0Ch
test eax, eax
je short loc_54f2bf
add eax, 030h
jmp short loc_54f2c2
loc_54f2bf:
lea eax, [ecx + 4]
loc_54f2c2:
fld dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fcomp dword ptr [esp + 01Ch]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fnstsw ax
mov dword ptr [esp + 4], edx
test ah, 041h
jne short loc_54f2f5
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], ecx
loc_54f2f5:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_54f314
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
loc_54f314:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_54f333
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
mov dword ptr [esp + 018h], eax
loc_54f333:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_54f395
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_54f395
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne short loc_54f395
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_54f395
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_54f395
fld dword ptr [esp + 8]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_54f395
mov al, 1
add esp, 0Ch
ret 018h
loc_54f395:
xor al, al
add esp, 0Ch
ret 018h
db 090h,090h,090h
.text ends
end
