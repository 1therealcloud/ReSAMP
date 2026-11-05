.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEFireAudioEntity14PlayFireSoundsEiR7CVector:near
extern _ZN18CAEFireAudioEntity15PlayWaterSoundsEiR7CVector:near
public _ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector
public loc_4dd3d4
public loc_4dd3ee
public loc_4dd416
.text segment byte public use32 'CODE'
_ZN18CAEFireAudioEntity13AddAudioEventEiR7CVector:
mov eax, dword ptr [esp + 4]
cmp eax, 089h
je short loc_4dd3ee
jle short loc_4dd3d4
cmp eax, 08Ch
jle short loc_4dd416
loc_4dd3d4:
mov edx, dword ptr [ecx + 084h]
test edx, edx
je short loc_4dd416
mov edx, dword ptr [ecx + 07Ch]
test edx, edx
jne short loc_4dd416
mov dword ptr [esp + 4], eax
jmp near ptr _ZN18CAEFireAudioEntity14PlayFireSoundsEiR7CVector
loc_4dd3ee:
mov eax, dword ptr [ecx + 084h]
test eax, eax
je short loc_4dd416
mov eax, dword ptr [ecx + 07Ch]
test eax, eax
jne short loc_4dd416
mov eax, dword ptr [ecx + 080h]
test eax, eax
jne short loc_4dd416
mov dword ptr [esp + 4], 089h
jmp near ptr _ZN18CAEFireAudioEntity15PlayWaterSoundsEiR7CVector
loc_4dd416:
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
