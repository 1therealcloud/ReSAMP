.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7829a0:near
public sub_7838d5
public loc_7838eb
.text segment byte public use32 'CODE'
sub_7838d5:
push esi
mov esi, ecx
call near ptr sub_7829a0
test byte ptr [esp + 8], 1
je short loc_7838eb
push esi
call near ptr _ZdlPv
pop ecx
loc_7838eb:
mov eax, esi
pop esi
ret 4
.text ends
end
