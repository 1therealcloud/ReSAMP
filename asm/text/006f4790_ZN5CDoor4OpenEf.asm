.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _ZN5CDoor4OpenEf
public loc_6f47c7
public loc_6f47d7
.text segment byte public use32 'CODE'
_ZN5CDoor4OpenEf:
fld dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fOne]
mov dword ptr [ecx + 010h], eax
fnstsw ax
test ah, 5
jp short loc_6f47c7
fld dword ptr [esp + 4]
fmul dword ptr [ecx]
fst dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6f47d7
mov dword ptr [ecx + 014h], 0
ret 4
loc_6f47c7:
mov al, byte ptr [ecx + 8]
test al, al
mov edx, dword ptr [ecx]
mov dword ptr [ecx + 0Ch], edx
js short loc_6f47d7
mov byte ptr [ecx + 0Bh], 1
loc_6f47d7:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
