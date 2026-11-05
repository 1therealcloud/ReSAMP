.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __FF_MSGBANNER:near
extern sub_82d520:near
extern unk_c9ac58:byte
extern unknown_libname_35:near
public _fast_error_exit
public loc_824504
.text segment byte public use32 'CODE'
_fast_error_exit:
cmp dword ptr ds:[unk_c9ac58], 1
jne short loc_824504
call near ptr __FF_MSGBANNER
loc_824504:
push dword ptr [esp + 4]
call near ptr sub_82d520
push 0FFh
call near ptr unknown_libname_35
pop ecx
pop ecx
ret
.text ends
end
