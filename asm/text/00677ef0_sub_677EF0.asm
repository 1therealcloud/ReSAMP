.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_677EF0
public loc_677f0a
.text segment byte public use32 'CODE'
_sub_677EF0:
mov al, byte ptr [ecx + 0Eh]
test al, al
jne short loc_677f0a
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_677f0a
xor al, al
ret
loc_677f0a:
mov al, 1
ret
db 090h,090h,090h
.text ends
end
