.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern sub_5034e0:near
extern sub_503870:near
public sub_4e6ae0
public loc_4e6b31
.text segment byte public use32 'CODE'
sub_4e6ae0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0A4h]
test eax, eax
je short loc_4e6b31
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_4e6b31
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_4e6b31
mov eax, dword ptr [esi + 0A4h]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
test ecx, ecx
je short loc_4e6b31
cmp dword ptr [ecx], 025h
jne short loc_4e6b31
push eax
mov ecx, esi
call near ptr sub_503870
pop esi
ret
loc_4e6b31:
mov ecx, esi
pop esi
jmp near ptr sub_5034e0
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
