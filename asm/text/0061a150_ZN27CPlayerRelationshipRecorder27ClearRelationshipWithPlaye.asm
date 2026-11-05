.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CPlayerRelationshipRecorder27ClearRelationshipWithPlayerEPK4CPed
public loc_61a156
public loc_61a164
.text segment byte public use32 'CODE'
_ZN27CPlayerRelationshipRecorder27ClearRelationshipWithPlayerEPK4CPed:
mov edx, dword ptr [esp + 4]
xor eax, eax
loc_61a156:
cmp dword ptr [ecx + eax*8], edx
je short loc_61a164
inc eax
cmp eax, 010h
jl short loc_61a156
ret 4
loc_61a164:
mov dword ptr [ecx + eax*8], 0
mov byte ptr [ecx + eax*8 + 4], 0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
