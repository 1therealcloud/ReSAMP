.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_8d2458:byte
extern unk_8d247c:byte
public sub_60a820
public loc_60a85c
public loc_60a872
public loc_60a888
.text segment byte public use32 'CODE'
sub_60a820:
mov ecx, dword ptr [ecx + 0480h]
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[unk_8d2458]
fld dword ptr [ecx + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_60a872
fdiv dword ptr ds:[unk_8d2458]
fsub dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60a85c
fstp st(0)
fld dword ptr ds:[fZero]
loc_60a85c:
mov eax, dword ptr [esp + 4]
shl eax, 5
fmul dword ptr [eax + unk_8d247c]
fadd dword ptr ds:[fOne]
ret 4
loc_60a872:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60a888
fld dword ptr ds:[fOne]
ret 4
loc_60a888:
fld dword ptr ds:[fZero]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
