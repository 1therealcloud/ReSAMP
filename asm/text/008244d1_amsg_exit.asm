.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __FF_MSGBANNER:near
extern sub_82d520:near
extern unk_8e2eb0:byte
extern unk_c9ac58:byte
public __amsg_exit
public loc_8244df
.text segment byte public use32 'CODE'
__amsg_exit:
cmp dword ptr ds:[unk_c9ac58], 1
jne short loc_8244df
call near ptr __FF_MSGBANNER
loc_8244df:
push dword ptr [esp + 4]
call near ptr sub_82d520
push 0FFh
call dword ptr ds:[unk_8e2eb0]
pop ecx
pop ecx
ret
.text ends
end
