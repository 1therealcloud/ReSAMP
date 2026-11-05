.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_782779:near
public sub_783897
public loc_7838ad
.text segment byte public use32 'CODE'
sub_783897:
push esi
mov esi, ecx
call near ptr sub_782779
test byte ptr [esp + 8], 1
je short loc_7838ad
push esi
call near ptr _ZdlPv
pop ecx
loc_7838ad:
mov eax, esi
pop esi
ret 4
.text ends
end
