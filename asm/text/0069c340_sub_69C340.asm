.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern unk_c09928:byte
public _sub_69C340
public loc_69c367
public loc_69c378
public loc_69c3a6
public loc_69c3b1
.text segment byte public use32 'CODE'
_sub_69C340:
mov eax, dword ptr [ecx + 8]
cmp eax, -1
jne short loc_69c367
mov eax, dword ptr [ecx + 4]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
neg al
sbb eax, eax
inc eax
ret
loc_69c367:
imul eax, eax, 02D4h
push esi
add eax, offset unk_c09928
push edi
mov edi, eax
xor esi, esi
loc_69c378:
push esi
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_69c3a6
push esi
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_69c3b1
loc_69c3a6:
inc esi
cmp esi, 8
jl short loc_69c378
pop edi
xor eax, eax
pop esi
ret
loc_69c3b1:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
