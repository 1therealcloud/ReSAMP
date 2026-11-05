.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEventGlobalGroupD2Ev:near
extern _ZdlPv:near
public _ZN17CEventGlobalGroupD0Ev
public loc_4abab8
.text segment byte public use32 'CODE'
_ZN17CEventGlobalGroupD0Ev:
push esi
mov esi, ecx
call near ptr _ZN17CEventGlobalGroupD2Ev
test byte ptr [esp + 8], 1
je short loc_4abab8
push esi
call near ptr _ZdlPv
add esp, 4
loc_4abab8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
