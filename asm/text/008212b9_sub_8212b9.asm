.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_8212ae:near
public sub_8212b9
public loc_8212cf
.text segment byte public use32 'CODE'
sub_8212b9:
push esi
mov esi, ecx
call near ptr sub_8212ae
test byte ptr [esp + 8], 1
je short loc_8212cf
push esi
call near ptr _ZdlPv
pop ecx
loc_8212cf:
mov eax, esi
pop esi
ret 4
.text ends
end
