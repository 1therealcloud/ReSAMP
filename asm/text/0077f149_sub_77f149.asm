.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_77f0f9:near
public sub_77f149
public loc_77f15f
.text segment byte public use32 'CODE'
sub_77f149:
push esi
mov esi, ecx
call near ptr sub_77f0f9
test byte ptr [esp + 8], 1
je short loc_77f15f
push esi
call near ptr _ZdlPv
pop ecx
loc_77f15f:
mov eax, esi
pop esi
ret 4
.text ends
end
