.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86EA40__destructor:near
extern _ZN5CTaskdlEPv:near
public CTask_86EA40__scalar_destructor
public loc_6436f8
.text segment byte public use32 'CODE'
CTask_86EA40__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CTask_86EA40__destructor
test byte ptr [esp + 8], 1
je short loc_6436f8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_6436f8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
