.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_9655a0:byte
extern unk_9655dc:byte
public sub_415540
public loc_415552
public loc_41556b
public loc_415571
public loc_41557f
.text segment byte public use32 'CODE'
sub_415540:
mov eax, dword ptr ds:[unk_9655dc]
push edi
xor edi, edi
test eax, eax
jle short loc_41557f
push esi
mov esi, offset unk_9655a0
loc_415552:
mov eax, dword ptr [esi]
test eax, eax
je short loc_415571
or dword ptr [eax + 01Ch], 080h
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_41556b
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_41556b:
mov dword ptr [esi], 0
loc_415571:
mov eax, dword ptr ds:[unk_9655dc]
inc edi
add esi, 4
cmp edi, eax
jl short loc_415552
pop esi
loc_41557f:
mov dword ptr ds:[unk_9655dc], 0
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
