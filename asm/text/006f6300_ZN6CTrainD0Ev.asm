.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTrainD2Ev:near
extern _ZN8CVehicledlEPv:near
public _ZN6CTrainD0Ev
public loc_6f6318
.text segment byte public use32 'CODE'
_ZN6CTrainD0Ev:
push esi
mov esi, ecx
call near ptr _ZN6CTrainD2Ev
test byte ptr [esp + 8], 1
je short loc_6f6318
push esi
call near ptr _ZN8CVehicledlEPv
add esp, 4
loc_6f6318:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
