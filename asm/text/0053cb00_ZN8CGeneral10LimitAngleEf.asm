.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859e2c:byte
extern unk_85a994:byte
extern unk_863abc:byte
public _ZN8CGeneral10LimitAngleEf
public loc_53cb11
public loc_53cb24
public loc_53cb31
public loc_53cb44
.text segment byte public use32 'CODE'
_ZN8CGeneral10LimitAngleEf:
fld dword ptr [esp + 4]
fcom dword ptr ds:[unk_85a994]
fnstsw ax
test ah, 1
jne short loc_53cb24
loc_53cb11:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_85a994]
fnstsw ax
test ah, 1
je short loc_53cb11
loc_53cb24:
fcom dword ptr ds:[unk_863abc]
fnstsw ax
test ah, 5
jp short loc_53cb44
loc_53cb31:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_863abc]
fnstsw ax
test ah, 5
jnp short loc_53cb31
loc_53cb44:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
