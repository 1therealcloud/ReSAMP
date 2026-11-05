.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_822e83:near
public sub_822f40
public loc_822f56
.text segment byte public use32 'CODE'
sub_822f40:
push esi
mov esi, ecx
call near ptr sub_822e83
test byte ptr [esp + 8], 1
je short loc_822f56
push esi
call near ptr _ZdlPv
pop ecx
loc_822f56:
mov eax, esi
pop esi
ret 4
.text ends
end
