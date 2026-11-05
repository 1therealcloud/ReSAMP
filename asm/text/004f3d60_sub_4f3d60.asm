.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_4f3d10:near
public sub_4f3d60
public loc_4f3d78
.text segment byte public use32 'CODE'
sub_4f3d60:
push esi
mov esi, ecx
call near ptr sub_4f3d10
test byte ptr [esp + 8], 1
je short loc_4f3d78
push esi
call near ptr _ZdlPv
add esp, 4
loc_4f3d78:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
