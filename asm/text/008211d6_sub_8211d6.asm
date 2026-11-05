.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_8211f2:near
public sub_8211d6
public loc_8211ec
.text segment byte public use32 'CODE'
sub_8211d6:
push esi
mov esi, ecx
call near ptr sub_8211f2
test byte ptr [esp + 8], 1
je short loc_8211ec
push esi
call near ptr _ZdlPv
pop ecx
loc_8211ec:
mov eax, esi
pop esi
ret 4
.text ends
end
