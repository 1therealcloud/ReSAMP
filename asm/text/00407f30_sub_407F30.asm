.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern unk_858b1c:byte
public _sub_407F30
public loc_407f73
public loc_407f76
.text segment byte public use32 'CODE'
_sub_407F30:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_407f76
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 4
je short loc_407f73
cmp ecx, 3
jne short loc_407f76
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_407f76
loc_407f73:
mov al, 1
ret
loc_407f76:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
