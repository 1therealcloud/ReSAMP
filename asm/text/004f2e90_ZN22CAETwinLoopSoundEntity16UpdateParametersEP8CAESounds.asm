.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern sub_4f2c10:near
public _ZN22CAETwinLoopSoundEntity16UpdateParametersEP8CAESounds
public loc_4f2eaf
public loc_4f2ebe
public loc_4f2ed8
.text segment byte public use32 'CODE'
_ZN22CAETwinLoopSoundEntity16UpdateParametersEP8CAESounds:
cmp word ptr [esp + 8], -1
mov eax, dword ptr [esp + 4]
jne short loc_4f2ebe
push esi
mov esi, dword ptr [ecx + 0A0h]
xor edx, edx
cmp eax, esi
jne short loc_4f2eaf
mov dword ptr [ecx + 0A0h], edx
loc_4f2eaf:
cmp eax, dword ptr [ecx + 0A4h]
pop esi
jne short loc_4f2ebe
mov dword ptr [ecx + 0A4h], edx
loc_4f2ebe:
cmp eax, dword ptr [ecx + 0A0h]
jne short loc_4f2ed8
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
cmp eax, dword ptr [ecx + 094h]
jbe short loc_4f2ed8
call near ptr sub_4f2c10
loc_4f2ed8:
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
