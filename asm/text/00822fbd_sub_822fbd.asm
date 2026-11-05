.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_822f94:near
public sub_822fbd
public loc_822fd3
.text segment byte public use32 'CODE'
sub_822fbd:
push esi
mov esi, ecx
call near ptr sub_822f94
test byte ptr [esp + 8], 1
je short loc_822fd3
push esi
call near ptr _ZdlPv
pop ecx
loc_822fd3:
mov eax, esi
pop esi
ret 4
.text ends
end
