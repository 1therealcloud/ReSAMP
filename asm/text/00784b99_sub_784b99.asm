.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern nullsub_71:near
public sub_784b99
public loc_784baf
.text segment byte public use32 'CODE'
sub_784b99:
push esi
mov esi, ecx
call near ptr nullsub_71
test byte ptr [esp + 8], 1
je short loc_784baf
push esi
call near ptr _ZdlPv
pop ecx
loc_784baf:
mov eax, esi
pop esi
ret 4
.text ends
end
