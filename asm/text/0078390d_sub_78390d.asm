.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_782e89:near
public sub_78390d
public loc_783923
.text segment byte public use32 'CODE'
sub_78390d:
push esi
mov esi, ecx
call near ptr sub_782e89
test byte ptr [esp + 8], 1
je short loc_783923
push esi
call near ptr _ZdlPv
pop ecx
loc_783923:
mov eax, esi
pop esi
ret 4
.text ends
end
