.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicledlEPv:near
extern _ZN9CQuadBikeD2Ev:near
public _ZN9CQuadBikeD0Ev
public loc_6ce458
.text segment byte public use32 'CODE'
_ZN9CQuadBikeD0Ev:
push esi
mov esi, ecx
call near ptr _ZN9CQuadBikeD2Ev
test byte ptr [esp + 8], 1
je short loc_6ce458
push esi
call near ptr _ZN8CVehicledlEPv
add esp, 4
loc_6ce458:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
