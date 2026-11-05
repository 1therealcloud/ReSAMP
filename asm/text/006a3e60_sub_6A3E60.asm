.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
public _sub_6A3E60
public loc_6a3e7c
public loc_6a3e95
.text segment byte public use32 'CODE'
_sub_6A3E60:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0978h]
test ecx, ecx
je short loc_6a3e7c
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0978h], 0
loc_6a3e7c:
mov ecx, dword ptr [esi + 097Ch]
test ecx, ecx
je short loc_6a3e95
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 097Ch], 0
loc_6a3e95:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
