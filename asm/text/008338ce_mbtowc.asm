.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___mbtowc_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public _mbtowc
public loc_8338e3
.text segment byte public use32 'CODE'
_mbtowc:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_8338e3
call near ptr ___updatetlocinfo
loc_8338e3:
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
push eax
call near ptr ___mbtowc_mt
add esp, 010h
ret
.text ends
end
