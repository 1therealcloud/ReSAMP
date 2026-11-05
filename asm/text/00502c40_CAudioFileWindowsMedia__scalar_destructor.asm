.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAudioFileWindowsMedia__destructor:near
extern _ZdlPv:near
public _CAudioFileWindowsMedia__scalar_destructor
public loc_502c58
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__scalar_destructor:
push esi
mov esi, ecx
call near ptr _CAudioFileWindowsMedia__destructor
test byte ptr [esp + 8], 1
je short loc_502c58
push esi
call near ptr _ZdlPv
add esp, 4
loc_502c58:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
