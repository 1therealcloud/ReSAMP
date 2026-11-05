.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleRunAnim@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskSimpleRunAnim@@UAEPAXI@Z
public loc_61bab8
.text segment byte public use32 'CODE'
??_GCTaskSimpleRunAnim@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskSimpleRunAnim@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_61bab8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_61bab8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
