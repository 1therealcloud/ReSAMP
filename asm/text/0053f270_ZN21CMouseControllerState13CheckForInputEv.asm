.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN21CMouseControllerState13CheckForInputEv
public loc_53f2c2
.text segment byte public use32 'CODE'
_ZN21CMouseControllerState13CheckForInputEv:
cmp byte ptr [ecx], 0
jne short loc_53f2c2
mov al, byte ptr [ecx + 1]
test al, al
jne short loc_53f2c2
mov al, byte ptr [ecx + 2]
test al, al
jne short loc_53f2c2
mov al, byte ptr [ecx + 3]
test al, al
jne short loc_53f2c2
mov al, byte ptr [ecx + 4]
test al, al
jne short loc_53f2c2
mov al, byte ptr [ecx + 5]
test al, al
jne short loc_53f2c2
mov al, byte ptr [ecx + 6]
test al, al
jne short loc_53f2c2
fld dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53f2c2
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53f2c2
xor al, al
ret
loc_53f2c2:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
