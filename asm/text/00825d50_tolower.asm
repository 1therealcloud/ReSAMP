.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___tolower_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public _tolower
public loc_825d65
.text segment byte public use32 'CODE'
_tolower:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_825d65
call near ptr ___updatetlocinfo
loc_825d65:
push dword ptr [esp + 4]
push eax
call near ptr ___tolower_mt
pop ecx
pop ecx
ret
db 0CCh,0CCh
.text ends
end
