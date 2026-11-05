.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CPlayerRelationshipRecorder5FlushEv
public loc_61a2c4
.text segment byte public use32 'CODE'
_ZN27CPlayerRelationshipRecorder5FlushEv:
xor edx, edx
xor eax, eax
loc_61a2c4:
mov dword ptr [ecx + eax*8], edx
mov byte ptr [ecx + eax*8 + 4], dl
inc eax
cmp eax, 010h
jl short loc_61a2c4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
