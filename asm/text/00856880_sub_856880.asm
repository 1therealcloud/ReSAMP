.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_c0b060:byte
public sub_856880
public loc_856890
public loc_8568a2
.text segment byte public use32 'CODE'
sub_856880:
push esi
push edi
mov esi, offset unk_c0b060
mov edi, 8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_856890:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_8568a2
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_8568a2:
add esi, 0Ch
dec edi
jne short loc_856890
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
