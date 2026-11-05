.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CPlayerRelationshipRecorder15AddRelationshipEPK4CPedi
public loc_61a192
.text segment byte public use32 'CODE'
_ZN27CPlayerRelationshipRecorder15AddRelationshipEPK4CPedi:
cmp dword ptr [ecx], 0
je short loc_61a192
mov eax, dword ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov dword ptr [ecx], eax
mov byte ptr [ecx + 4], dl
loc_61a192:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
