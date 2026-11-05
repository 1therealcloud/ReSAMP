.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_782662:near
public sub_78387b
public loc_783891
.text segment byte public use32 'CODE'
sub_78387b:
push esi
mov esi, ecx
call near ptr sub_782662
test byte ptr [esp + 8], 1
je short loc_783891
push esi
call near ptr _ZdlPv
pop ecx
loc_783891:
mov eax, esi
pop esi
ret 4
.text ends
end
