.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7aafc8:near
public sub_7ab7c0
public loc_7ab7d6
.text segment byte public use32 'CODE'
sub_7ab7c0:
push esi
mov esi, ecx
call near ptr sub_7aafc8
test byte ptr [esp + 8], 1
je short loc_7ab7d6
push esi
call near ptr _ZdlPv
pop ecx
loc_7ab7d6:
mov eax, esi
pop esi
ret 4
.text ends
end
