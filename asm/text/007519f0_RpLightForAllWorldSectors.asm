.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldForAllWorldSectors:near
extern unk_c925b0:byte
public _RpLightForAllWorldSectors
public loc_751a26
public loc_751a38
public loc_751a52
public loc_751a59
.text segment byte public use32 'CODE'
_RpLightForAllWorldSectors:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
cmp byte ptr [esi + 1], 080h
jae short loc_751a26
mov eax, dword ptr ds:[unk_c925b0]
mov eax, dword ptr [eax + esi*1]
test eax, eax
je short loc_751a52
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push ecx
push edx
push eax
call near ptr _RpWorldForAllWorldSectors
add esp, 0Ch
test eax, eax
jne short loc_751a52
pop edi
pop esi
pop ebp
pop ebx
ret
loc_751a26:
mov eax, dword ptr [esi + 02Ch]
lea edi, [esi + 02Ch]
cmp eax, edi
je short loc_751a52
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_751a38:
mov esi, dword ptr [eax]
mov eax, dword ptr [eax + 8]
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_751a59
cmp esi, edi
mov eax, esi
jne short loc_751a38
mov esi, dword ptr [esp + 014h]
loc_751a52:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_751a59:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
