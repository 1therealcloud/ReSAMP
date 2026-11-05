.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskComplexUseClosestFreeScriptedAttractor@@UAEPAXI@Z
public loc_639528
.text segment byte public use32 'CODE'
??_GCTaskComplexUseClosestFreeScriptedAttractor@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz
test byte ptr [esp + 8], 1
je short loc_639528
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_639528:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
