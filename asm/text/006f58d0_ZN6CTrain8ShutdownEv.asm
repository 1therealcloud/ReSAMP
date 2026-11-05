.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern StationDist:byte
extern _ZdaPv:near
extern pTrackNodes:byte
public _ZN6CTrain8ShutdownEv
public loc_6f58d6
public loc_6f58e5
.text segment byte public use32 'CODE'
_ZN6CTrain8ShutdownEv:
push esi
mov esi, offset pTrackNodes
loc_6f58d6:
mov eax, dword ptr [esi]
test eax, eax
je short loc_6f58e5
push eax
call near ptr _ZdaPv
add esp, 4
loc_6f58e5:
mov dword ptr [esi], 0
add esi, 4
cmp esi, offset StationDist
jl short loc_6f58d6
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
