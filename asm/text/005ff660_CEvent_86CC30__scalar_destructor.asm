.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86CC30__destructor:near
extern _ZN6CEventdlEPv:near
public _CEvent_86CC30__scalar_destructor
public loc_5ff678
.text segment byte public use32 'CODE'
_CEvent_86CC30__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CEvent_86CC30__destructor
test byte ptr [esp + 8], 1
je short loc_5ff678
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_5ff678:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
