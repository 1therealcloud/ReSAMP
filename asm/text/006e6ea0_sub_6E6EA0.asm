.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b90:byte
extern unk_858f34:byte
extern unk_8d37d0:byte
public _sub_6E6EA0
public loc_6e6eca
public loc_6e6eed
.text segment byte public use32 'CODE'
_sub_6E6EA0:
fld dword ptr ds:[fOne]
fild dword ptr ds:[unk_8d37d0]
fdivr dword ptr [esp + 4]
fst dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6e6eca
fstp st(0)
fld dword ptr ds:[fZero]
ret
loc_6e6eca:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_6e6eed
fstp st(0)
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b90]
loc_6e6eed:
ret
db 090h,090h
.text ends
end
