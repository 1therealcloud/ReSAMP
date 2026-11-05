.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_782c32:near
public sub_7838f1
public loc_783907
.text segment byte public use32 'CODE'
sub_7838f1:
push esi
mov esi, ecx
call near ptr sub_782c32
test byte ptr [esp + 8], 1
je short loc_783907
push esi
call near ptr _ZdlPv
pop ecx
loc_783907:
mov eax, esi
pop esi
ret 4
.text ends
end
