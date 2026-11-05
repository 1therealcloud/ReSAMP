.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK27CPlayerRelationshipRecorder25GetRelationshipWithPlayerEPK4CPed
public loc_61a1b0
public loc_61a1bf
.text segment byte public use32 'CODE'
_ZNK27CPlayerRelationshipRecorder25GetRelationshipWithPlayerEPK4CPed:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
xor edx, edx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_61a1b0:
cmp dword ptr [ecx + edx*8], esi
je short loc_61a1bf
inc edx
cmp edx, 010h
jl short loc_61a1b0
pop esi
ret 4
loc_61a1bf:
mov al, byte ptr [ecx + edx*8 + 4]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
