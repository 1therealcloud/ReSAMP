.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
public sub_73b360
public loc_73b37b
.text segment byte public use32 'CODE'
sub_73b360:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_73b37b
cmp dword ptr [esi], 012h
je short loc_73b37b
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 018h], 0
loc_73b37b:
pop esi
ret
db 090h,090h,090h
.text ends
end
