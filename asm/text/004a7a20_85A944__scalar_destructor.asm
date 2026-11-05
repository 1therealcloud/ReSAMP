.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _85A944__destructor:near
extern _ZdlPv:near
public _85A944__scalar_destructor
public loc_4a7a38
.text segment byte public use32 'CODE'
_85A944__scalar_destructor:
push esi
mov esi, ecx
call near ptr _85A944__destructor
test byte ptr [esp + 8], 1
je short loc_4a7a38
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a7a38:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
