.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCover11m_NumPointsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_c197d8:byte
extern unk_c1a2c8:byte
public sub_698740
public loc_698750
public loc_698767
public loc_69877c
.text segment byte public use32 'CODE'
sub_698740:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, offset unk_c197d8
jmp short loc_698750
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_698750:
mov al, byte ptr [esi - 010h]
test al, al
je short loc_69877c
mov ecx, dword ptr [esi]
cmp edi, ecx
jne short loc_69877c
test ecx, ecx
je short loc_698767
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_698767:
mov eax, dword ptr ds:[_ZN6CCover11m_NumPointsE]
dec eax
mov byte ptr [esi - 010h], 0
mov dword ptr [esi], 0
mov dword ptr ds:[_ZN6CCover11m_NumPointsE], eax
loc_69877c:
add esi, 01Ch
cmp esi, offset unk_c1a2c8
jl short loc_698750
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
