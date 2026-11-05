.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3cdc:near
public sub_7b3cee
public loc_7b3d02
.text segment byte public use32 'CODE'
sub_7b3cee:
mov eax, dword ptr [esp + 4]
or eax, dword ptr [esp + 8]
push eax
call near ptr sub_7b3cdc
test eax, eax
jl short loc_7b3d02
xor eax, eax
loc_7b3d02:
ret 8
.text ends
end
