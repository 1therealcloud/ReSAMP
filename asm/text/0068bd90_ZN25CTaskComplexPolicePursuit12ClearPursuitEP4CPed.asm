.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN7CWanted16RemovePursuitCopEP7CCopPed:near
public _ZN25CTaskComplexPolicePursuit12ClearPursuitEP4CPed
public loc_68bdaf
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuit12ClearPursuitEP4CPed:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_68bdaf
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
jmp near ptr _ZN7CWanted16RemovePursuitCopEP7CCopPed
loc_68bdaf:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
