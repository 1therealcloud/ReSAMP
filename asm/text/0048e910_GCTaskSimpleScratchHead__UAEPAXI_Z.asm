.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleScratchHead@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskSimpleScratchHead@@UAEPAXI@Z
public loc_48e928
.text segment byte public use32 'CODE'
??_GCTaskSimpleScratchHead@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskSimpleScratchHead@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_48e928
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_48e928:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
