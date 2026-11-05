.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_78238d:near
public sub_783843
public loc_783859
.text segment byte public use32 'CODE'
sub_783843:
push esi
mov esi, ecx
call near ptr sub_78238d
test byte ptr [esp + 8], 1
je short loc_783859
push esi
call near ptr _ZdlPv
pop ecx
loc_783859:
mov eax, esi
pop esi
ret 4
.text ends
end
