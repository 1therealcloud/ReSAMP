.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7a4b64:near
public sub_7a5985
public loc_7a599b
.text segment byte public use32 'CODE'
sub_7a5985:
push esi
mov esi, ecx
call near ptr sub_7a4b64
test byte ptr [esp + 8], 1
je short loc_7a599b
push esi
call near ptr _ZdlPv
pop ecx
loc_7a599b:
mov eax, esi
pop esi
ret 4
.text ends
end
