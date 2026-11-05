.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_594ba0
public loc_594ba5
public loc_594bb6
.text segment byte public use32 'CODE'
sub_594ba0:
xor eax, eax
lea edx, [ecx + 078h]
loc_594ba5:
cmp dword ptr [edx], 0
je short loc_594bb6
inc eax
add edx, 4
cmp eax, 010h
jl short loc_594ba5
ret 4
loc_594bb6:
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4 + 078h], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
