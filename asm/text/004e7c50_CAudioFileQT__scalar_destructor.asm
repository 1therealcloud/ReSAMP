.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAudioFileQT__destructor:near
extern _ZdlPv:near
public _CAudioFileQT__scalar_destructor
public loc_4e7c68
.text segment byte public use32 'CODE'
_CAudioFileQT__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CAudioFileQT__destructor
test byte ptr [esp + 8], 1
je short loc_4e7c68
push esi
call near ptr _ZdlPv
add esp, 4
loc_4e7c68:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
