.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D13A0
public loc_4d13bb
public loc_4d13cc
.text segment byte public use32 'CODE'
_sub_4D13A0:
mov al, byte ptr [ecx + 02Eh]
test al, 1
je short loc_4d13cc
shr al, 5
test al, 1
jne short loc_4d13bb
fld dword ptr [ecx + 024h]
fmul dword ptr [esp + 4]
fstp dword ptr [ecx + 028h]
ret 8
loc_4d13bb:
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 010h]
fmul dword ptr [esp + 8]
fmul dword ptr [esp + 4]
fstp dword ptr [ecx + 028h]
loc_4d13cc:
ret 8
db 090h
.text ends
end
