.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7850fa:near
public sub_78518f
public loc_7851a5
.text segment byte public use32 'CODE'
sub_78518f:
push esi
mov esi, ecx
call near ptr sub_7850fa
test byte ptr [esp + 8], 1
je short loc_7851a5
push esi
call near ptr _ZdlPv
pop ecx
loc_7851a5:
mov eax, esi
pop esi
ret 4
.text ends
end
