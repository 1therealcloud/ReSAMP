.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_780c78:near
public sub_780c93
public loc_780ca9
.text segment byte public use32 'CODE'
sub_780c93:
push esi
mov esi, ecx
call near ptr sub_780c78
test byte ptr [esp + 8], 1
je short loc_780ca9
push esi
call near ptr _ZdlPv
pop ecx
loc_780ca9:
mov eax, esi
pop esi
ret 4
.text ends
end
