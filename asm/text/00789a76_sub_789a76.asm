.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_785a3f:near
public sub_789a76
public loc_789a8c
.text segment byte public use32 'CODE'
sub_789a76:
push esi
mov esi, ecx
call near ptr sub_785a3f
test byte ptr [esp + 8], 1
je short loc_789a8c
push esi
call near ptr _ZdlPv
pop ecx
loc_789a8c:
mov eax, esi
pop esi
ret 4
.text ends
end
