.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5397f0
public loc_539800
public loc_539845
.text segment byte public use32 'CODE'
sub_5397f0:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
push edi
xor edi, edi
mov edx, 03Ch
loc_539800:
mov al, byte ptr [ecx]
test al, 1
je short loc_539845
test al, 2
jne short loc_539845
fld dword ptr [esi]
fld dword ptr [esi + 4]
fld dword ptr [ecx + 4]
fld dword ptr [ecx + 8]
fstp dword ptr [esp + 014h]
fsub st(0), st(2)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fsqrt
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_539845
inc edi
loc_539845:
add ecx, 028h
dec edx
jne short loc_539800
mov eax, edi
pop edi
pop esi
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
