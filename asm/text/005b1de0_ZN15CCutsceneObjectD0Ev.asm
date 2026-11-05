.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CCutsceneObjectD2Ev:near
extern _ZN7CObjectdlEPv:near
public _ZN15CCutsceneObjectD0Ev
public loc_5b1df8
.text segment byte public use32 'CODE'
_ZN15CCutsceneObjectD0Ev:
push esi
mov esi, ecx
call near ptr _ZN15CCutsceneObjectD2Ev
test byte ptr [esp + 8], 1
je short loc_5b1df8
push esi
call near ptr _ZN7CObjectdlEPv
add esp, 4
loc_5b1df8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
