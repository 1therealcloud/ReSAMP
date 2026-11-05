.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CTrailerD2Ev:near
extern _ZN8CVehicledlEPv:near
public _ZN8CTrailerD0Ev
public loc_6cf198
.text segment byte public use32 'CODE'
_ZN8CTrailerD0Ev:
push esi
mov esi, ecx
call near ptr _ZN8CTrailerD2Ev
test byte ptr [esp + 8], 1
je short loc_6cf198
push esi
call near ptr _ZN8CVehicledlEPv
add esp, 4
loc_6cf198:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
