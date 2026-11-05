.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FatalAppExitA:byte
extern unknown_libname_35:near
public __lockerr_exit
.text segment byte public use32 'CODE'
__lockerr_exit:
push dword ptr [esp + 4]
push 0
call dword ptr ds:[FatalAppExitA]
push 0FFh
call near ptr unknown_libname_35
pop ecx
ret
.text ends
end
