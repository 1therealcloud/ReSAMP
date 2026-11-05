.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_78492e:near
public sub_784b3b
public loc_784b51
.text segment byte public use32 'CODE'
sub_784b3b:
push esi
mov esi, ecx
call near ptr sub_78492e
test byte ptr [esp + 8], 1
je short loc_784b51
push esi
call near ptr _ZdlPv
pop ecx
loc_784b51:
mov eax, esi
pop esi
ret 4
.text ends
end
