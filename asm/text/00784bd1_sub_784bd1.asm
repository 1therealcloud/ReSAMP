.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7851da:near
public sub_784bd1
public loc_784be7
.text segment byte public use32 'CODE'
sub_784bd1:
push esi
mov esi, ecx
call near ptr sub_7851da
test byte ptr [esp + 8], 1
je short loc_784be7
push esi
call near ptr _ZdlPv
pop ecx
loc_784be7:
mov eax, esi
pop esi
ret 4
.text ends
end
