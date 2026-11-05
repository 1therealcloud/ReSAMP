.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysicalD2Ev:near
extern _ZdlPv:near
public _ZN9CPhysicalD0Ev
public loc_5449a8
.text segment byte public use32 'CODE'
_ZN9CPhysicalD0Ev:
push esi
mov esi, ecx
call near ptr _ZN9CPhysicalD2Ev
test byte ptr [esp + 8], 1
je short loc_5449a8
push esi
call near ptr _ZdlPv
add esp, 4
loc_5449a8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
