.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7834d4:near
public sub_783961
public loc_783977
.text segment byte public use32 'CODE'
sub_783961:
push esi
mov esi, ecx
call near ptr sub_7834d4
test byte ptr [esp + 8], 1
je short loc_783977
push esi
call near ptr _ZdlPv
pop ecx
loc_783977:
mov eax, esi
pop esi
ret 4
.text ends
end
