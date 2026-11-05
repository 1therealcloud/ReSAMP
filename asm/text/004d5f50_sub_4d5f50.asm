.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern dwClumpAnimExtOffset:byte
extern sub_4cf0e0:near
public sub_4d5f50
public loc_4d5f73
.text segment byte public use32 'CODE'
sub_4d5f50:
push 014h
call near ptr _Znwj
add esp, 4
test eax, eax
je short loc_4d5f73
mov ecx, eax
call near ptr sub_4cf0e0
mov edx, dword ptr ds:[dwClumpAnimExtOffset]
mov ecx, dword ptr [esp + 4]
mov dword ptr [edx + ecx*1], eax
ret
loc_4d5f73:
mov edx, dword ptr ds:[dwClumpAnimExtOffset]
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr [edx + ecx*1], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
