.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b25ab:near
public sub_7b3cdc
public loc_7b3ceb
.text segment byte public use32 'CODE'
sub_7b3cdc:
push dword ptr [esp + 4]
call near ptr sub_7b25ab
test eax, eax
jl short loc_7b3ceb
xor eax, eax
loc_7b3ceb:
ret 4
.text ends
end
