.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CAnimatedBuildingD2Ev:near
extern _ZN9CBuildingdlEPv:near
public _ZN17CAnimatedBuildingD0Ev
public loc_537a68
.text segment byte public use32 'CODE'
_ZN17CAnimatedBuildingD0Ev:
push esi
mov esi, ecx
call near ptr _ZN17CAnimatedBuildingD2Ev
test byte ptr [esp + 8], 1
je short loc_537a68
push esi
call near ptr _ZN9CBuildingdlEPv
add esp, 4
loc_537a68:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
