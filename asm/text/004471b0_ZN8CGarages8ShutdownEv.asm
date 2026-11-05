.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEDoorAudioEntity5ResetEv:near
extern _ZN8CGarages10NumGaragesE:byte
extern unk_96c098:byte
extern unk_96eac8:byte
public _ZN8CGarages8ShutdownEv
public loc_4471c0
.text segment byte public use32 'CODE'
_ZN8CGarages8ShutdownEv:
push esi
mov dword ptr ds:[_ZN8CGarages10NumGaragesE], 0
mov esi, offset unk_96c098
loc_4471c0:
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity5ResetEv
add esi, 0D8h
cmp esi, offset unk_96eac8
jl short loc_4471c0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
