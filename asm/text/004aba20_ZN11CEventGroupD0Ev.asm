.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup5FlushEb:near
extern _ZTV11CEventGroup:byte
extern _ZdlPv:near
public _ZN11CEventGroupD0Ev
public loc_4aba40
.text segment byte public use32 'CODE'
_ZN11CEventGroupD0Ev:
push esi
mov esi, ecx
push 0
mov dword ptr [esi], offset _ZTV11CEventGroup
call near ptr _ZN11CEventGroup5FlushEb
test byte ptr [esp + 8], 1
je short loc_4aba40
push esi
call near ptr _ZdlPv
add esp, 4
loc_4aba40:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
