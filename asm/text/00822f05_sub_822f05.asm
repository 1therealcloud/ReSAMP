.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_822e2f:near
public sub_822f05
public loc_822f1b
.text segment byte public use32 'CODE'
sub_822f05:
push esi
mov esi, ecx
call near ptr sub_822e2f
test byte ptr [esp + 8], 1
je short loc_822f1b
push esi
call near ptr _ZdlPv
pop ecx
loc_822f1b:
mov eax, esi
pop esi
ret 4
.text ends
end
