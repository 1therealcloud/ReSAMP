.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_783072:near
public sub_783929
public loc_78393f
.text segment byte public use32 'CODE'
sub_783929:
push esi
mov esi, ecx
call near ptr sub_783072
test byte ptr [esp + 8], 1
je short loc_78393f
push esi
call near ptr _ZdlPv
pop ecx
loc_78393f:
mov eax, esi
pop esi
ret 4
.text ends
end
