.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_85a310:byte
extern unk_8cc15c:byte
extern unk_8cc160:byte
extern unk_8cc164:byte
extern unk_8cc168:byte
extern unk_8cc188:byte
public sub_4f5c60
public loc_4f5c62
public loc_4f5c7e
public loc_4f5ce0
public loc_4f5ce9
.text segment byte public use32 'CODE'
sub_4f5c60:
xor ecx, ecx
loc_4f5c62:
movsx eax, cx
fld dword ptr [eax*8 + unk_8cc164]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
je short loc_4f5c7e
inc ecx
cmp cx, 5
jl short loc_4f5c62
loc_4f5c7e:
fld dword ptr [esp + 4]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
je short loc_4f5ce9
cmp cx, 5
je short loc_4f5ce9
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4f5ce0
test cx, cx
je short loc_4f5ce0
fld dword ptr [esp + 4]
movsx eax, cx
shl eax, 3
fsub dword ptr [eax + unk_8cc15c]
fld dword ptr [eax + unk_8cc164]
fsub dword ptr [eax + unk_8cc15c]
fdivp st(1), st(0)
fld dword ptr [eax + unk_8cc168]
fsub dword ptr [eax + unk_8cc160]
fmulp st(1), st(0)
fadd dword ptr [eax + unk_8cc160]
ret 4
loc_4f5ce0:
fld dword ptr ds:[unk_8cc168]
ret 4
loc_4f5ce9:
fld dword ptr ds:[unk_8cc188]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
