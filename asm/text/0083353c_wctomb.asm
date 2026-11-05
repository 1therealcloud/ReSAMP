.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___updatetlocinfo:near
extern ___wctomb_mt:near
extern __getptd:near
extern unk_8e2f14:byte
public _wctomb
public loc_833551
.text segment byte public use32 'CODE'
_wctomb:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_833551
call near ptr ___updatetlocinfo
loc_833551:
push dword ptr [esp + 8]
push dword ptr [esp + 8]
push eax
call near ptr ___wctomb_mt
add esp, 0Ch
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
