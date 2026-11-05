.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CInformGroupEvent7ProcessEv:near
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern unk_a9b098:byte
public _ZN22CInformGroupEventQueue7ProcessEv
public loc_4b2ae6
.text segment byte public use32 'CODE'
_ZN22CInformGroupEventQueue7ProcessEv:
push esi
mov esi, offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
loc_4b2ae6:
mov ecx, esi
call near ptr _ZN17CInformGroupEvent7ProcessEv
add esi, 010h
cmp esi, offset unk_a9b098
jl short loc_4b2ae6
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
