.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_4dfb20:near
public _sub_4D8670
public loc_4d8688
.text segment byte public use32 'CODE'
_sub_4D8670:
push esi
mov esi, ecx
call near ptr sub_4dfb20
test byte ptr [esp + 8], 1
je short loc_4d8688
push esi
call near ptr _ZdlPv
add esp, 4
loc_4d8688:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
