.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
public _sub_4F6320
public loc_4f6349
.text segment byte public use32 'CODE'
_sub_4F6320:
movsx eax, word ptr [esp + 4]
push esi
lea esi, [ecx + eax*8 + 0E8h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4f6349
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi], 0
loc_4f6349:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
