.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummydlEPv:near
extern _ZN9CDummyPedD2Ev:near
public _ZN9CDummyPedD0Ev
public loc_5de328
.text segment byte public use32 'CODE'
_ZN9CDummyPedD0Ev:
push esi
mov esi, ecx
call near ptr _ZN9CDummyPedD2Ev
test byte ptr [esp + 8], 1
je short loc_5de328
push esi
call near ptr _ZN6CDummydlEPv
add esp, 4
loc_5de328:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
