.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CPlayerRelationshipRecorderC2Ev
public loc_61a2a6
.text segment byte public use32 'CODE'
_ZN27CPlayerRelationshipRecorderC2Ev:
mov eax, ecx
xor ecx, ecx
xor edx, edx
loc_61a2a6:
mov dword ptr [eax + edx*8], ecx
mov byte ptr [eax + edx*8 + 4], cl
inc edx
cmp edx, 010h
jl short loc_61a2a6
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
