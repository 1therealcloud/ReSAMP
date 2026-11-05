.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_85862c:byte
extern unk_858bf4:byte
extern unk_859014:byte
extern unk_8ac270:byte
public _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
public loc_4d7f38
.text segment byte public use32 'CODE'
_ZN19CAEAudioEnvironment22GetDistanceAttenuationEf:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858bf4]
fnstsw ax
test ah, 1
jne short loc_4d7f38
fld dword ptr ds:[unk_859014]
ret
loc_4d7f38:
fld dword ptr [esp + 4]
sub esp, 8
fmul dword ptr ds:[unk_85862c]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
fld dword ptr [eax*4 + unk_8ac270]
ret
db 090h,090h,090h
.text ends
end
