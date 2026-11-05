.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_85a310:byte
extern unk_8cc184:byte
extern unk_8cc188:byte
extern unk_8cc18c:byte
extern unk_8cc190:byte
extern unk_8cc1b0:byte
public sub_4f60b0
public loc_4f60b2
public loc_4f60ce
public loc_4f6130
public loc_4f6139
.text segment byte public use32 'CODE'
sub_4f60b0:
xor ecx, ecx
loc_4f60b2:
movsx eax, cx
fld dword ptr [eax*8 + unk_8cc18c]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
je short loc_4f60ce
inc ecx
cmp cx, 5
jl short loc_4f60b2
loc_4f60ce:
fld dword ptr [esp + 4]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
je short loc_4f6139
cmp cx, 5
je short loc_4f6139
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4f6130
test cx, cx
je short loc_4f6130
fld dword ptr [esp + 4]
movsx eax, cx
shl eax, 3
fsub dword ptr [eax + unk_8cc184]
fld dword ptr [eax + unk_8cc18c]
fsub dword ptr [eax + unk_8cc184]
fdivp st(1), st(0)
fld dword ptr [eax + unk_8cc190]
fsub dword ptr [eax + unk_8cc188]
fmulp st(1), st(0)
fadd dword ptr [eax + unk_8cc188]
ret 4
loc_4f6130:
fld dword ptr ds:[unk_8cc190]
ret 4
loc_4f6139:
fld dword ptr ds:[unk_8cc1b0]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
