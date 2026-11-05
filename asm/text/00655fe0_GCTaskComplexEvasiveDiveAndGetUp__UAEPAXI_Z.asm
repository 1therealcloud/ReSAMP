.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexEvasiveDiveAndGetUp@@UAE@XC:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskComplexEvasiveDiveAndGetUp@@UAEPAXI@Z
public loc_655ff8
.text segment byte public use32 'CODE'
??_GCTaskComplexEvasiveDiveAndGetUp@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskComplexEvasiveDiveAndGetUp@@UAE@XC
test byte ptr [esp + 8], 1
je short loc_655ff8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_655ff8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
