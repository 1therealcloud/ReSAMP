.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent:near
public CTaskSimpleSlideToCoord__m18
public loc_66c4db
.text segment byte public use32 'CODE'
CTaskSimpleSlideToCoord__m18:
test byte ptr [ecx + 078h], 2
je short loc_66c4db
jmp near ptr _ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent
loc_66c4db:
mov al, 1
ret 0Ch
.text ends
end
