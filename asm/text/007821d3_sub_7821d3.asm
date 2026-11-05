.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_7820b8:near
public sub_7821d3
public loc_7821f2
.text segment byte public use32 'CODE'
sub_7821d3:
mov edx, dword ptr [esp + 4]
push edx
call near ptr sub_781efd
test eax, eax
je short loc_7821f2
lea eax, [edx + 010h]
add ecx, 010h
call near ptr sub_7820b8
neg eax
sbb eax, eax
neg eax
loc_7821f2:
ret 4
.text ends
end
