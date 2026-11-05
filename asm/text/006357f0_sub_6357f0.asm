.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bfc:byte
public sub_6357f0
public loc_635800
public loc_635811
public loc_635826
public loc_63584c
.text segment byte public use32 'CODE'
sub_6357f0:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset unk_c188fc
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_635800:
cmp edx, dword ptr [eax]
je short loc_635811
add eax, 010h
inc ecx
cmp eax, offset unk_c18bfc
jl short loc_635800
pop esi
ret
loc_635811:
shl ecx, 4
mov esi, ecx
mov ecx, dword ptr [esi + unk_c188fc]
test ecx, ecx
je short loc_635826
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_635826:
mov ecx, dword ptr [esi + unk_c188f0]
test ecx, ecx
mov dword ptr [esi + unk_c188fc], 0
lea esi, [esi + unk_c188f0]
je short loc_63584c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_63584c:
pop esi
ret
db 090h,090h
.text ends
end
