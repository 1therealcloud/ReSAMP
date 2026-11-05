.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_783383:near
public sub_783945
public loc_78395b
.text segment byte public use32 'CODE'
sub_783945:
push esi
mov esi, ecx
call near ptr sub_783383
test byte ptr [esp + 8], 1
je short loc_78395b
push esi
call near ptr _ZdlPv
pop ecx
loc_78395b:
mov eax, esi
pop esi
ret 4
.text ends
end
