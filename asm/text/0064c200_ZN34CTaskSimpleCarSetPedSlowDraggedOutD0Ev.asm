.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
public _ZN34CTaskSimpleCarSetPedSlowDraggedOutD0Ev
public loc_64c218
.text segment byte public use32 'CODE'
_ZN34CTaskSimpleCarSetPedSlowDraggedOutD0Ev:
push esi
mov esi, ecx
call near ptr _ZN34CTaskSimpleCarSetPedSlowDraggedOutD2Ev
test byte ptr [esp + 8], 1
je short loc_64c218
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_64c218:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
