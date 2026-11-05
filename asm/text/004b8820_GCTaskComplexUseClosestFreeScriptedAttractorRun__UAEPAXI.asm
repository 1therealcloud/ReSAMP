.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexUseClosestFreeScriptedAttractorRun@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskComplexUseClosestFreeScriptedAttractorRun@@UAEPAXI@Z
public loc_4b8838
.text segment byte public use32 'CODE'
??_GCTaskComplexUseClosestFreeScriptedAttractorRun@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskComplexUseClosestFreeScriptedAttractorRun@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_4b8838
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_4b8838:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
