.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskSimpleWaitUntilAreaCodesMatch@@UAEPAXI@Z
public loc_6397b8
.text segment byte public use32 'CODE'
??_GCTaskSimpleWaitUntilAreaCodesMatch@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_6397b8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_6397b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
