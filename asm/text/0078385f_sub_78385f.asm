.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7824dd:near
public sub_78385f
public loc_783875
.text segment byte public use32 'CODE'
sub_78385f:
push esi
mov esi, ecx
call near ptr sub_7824dd
test byte ptr [esp + 8], 1
je short loc_783875
push esi
call near ptr _ZdlPv
pop ecx
loc_783875:
mov eax, esi
pop esi
ret 4
.text ends
end
