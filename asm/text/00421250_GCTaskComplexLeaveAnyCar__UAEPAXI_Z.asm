.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexLeaveAnyCar__dtor:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskComplexLeaveAnyCar@@UAEPAXI@Z
public loc_421268
.text segment byte public use32 'CODE'
??_GCTaskComplexLeaveAnyCar@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr CTaskComplexLeaveAnyCar__dtor
test byte ptr [esp + 8], 1
je short loc_421268
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_421268:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
