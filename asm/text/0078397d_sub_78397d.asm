.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_78361d:near
public sub_78397d
public loc_783993
.text segment byte public use32 'CODE'
sub_78397d:
push esi
mov esi, ecx
call near ptr sub_78361d
test byte ptr [esp + 8], 1
je short loc_783993
push esi
call near ptr _ZdlPv
pop ecx
loc_783993:
mov eax, esi
pop esi
ret 4
.text ends
end
