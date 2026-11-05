.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_781ed0:near
public sub_7837c7
public loc_7837dd
.text segment byte public use32 'CODE'
sub_7837c7:
push esi
mov esi, ecx
call near ptr sub_781ed0
test byte ptr [esp + 8], 1
je short loc_7837dd
push esi
call near ptr _ZdlPv
pop ecx
loc_7837dd:
mov eax, esi
pop esi
ret 4
.text ends
end
