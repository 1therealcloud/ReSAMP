.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CPathFind30TidyUpNodeSwitchesAfterMissionEv
public loc_44d3c0
.text segment byte public use32 'CODE'
_ZN9CPathFind30TidyUpNodeSwitchesAfterMissionEv:
mov eax, dword ptr [ecx + 03568h]
cmp eax, 036h
jl short loc_44d3c0
mov eax, 036h
loc_44d3c0:
mov dword ptr [ecx + 03568h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
