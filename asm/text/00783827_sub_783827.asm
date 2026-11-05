.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_78227f:near
public sub_783827
public loc_78383d
.text segment byte public use32 'CODE'
sub_783827:
push esi
mov esi, ecx
call near ptr sub_78227f
test byte ptr [esp + 8], 1
je short loc_78383d
push esi
call near ptr _ZdlPv
pop ecx
loc_78383d:
mov eax, esi
pop esi
ret 4
.text ends
end
