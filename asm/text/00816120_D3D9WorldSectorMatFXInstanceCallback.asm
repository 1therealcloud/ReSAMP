.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9WorldSectorGetUsageFlags:near
extern _RpD3D9WorldSectorSetUsageFlags:near
extern unk_c9ab74:byte
extern unk_c9abc0:byte
extern unk_c9abc8:byte
public _D3D9WorldSectorMatFXInstanceCallback
public loc_816132
public loc_81614c
public loc_81616a
.text segment byte public use32 'CODE'
_D3D9WorldSectorMatFXInstanceCallback:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov ebx, dword ptr [ebp + 4]
lea edi, [ebp + 048h]
loc_816132:
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_81616a
mov eax, dword ptr [eax + 030h]
dec eax
je short loc_81614c
sub eax, 2
jne short loc_81616a
loc_81614c:
mov eax, dword ptr ds:[unk_c9abc0]
test eax, eax
je short loc_81616a
push esi
call near ptr _RpD3D9WorldSectorGetUsageFlags
or eax, 010000h
push eax
push esi
call near ptr _RpD3D9WorldSectorSetUsageFlags
add esp, 0Ch
loc_81616a:
add edi, 024h
dec ebx
jne short loc_816132
mov edx, dword ptr [esp + 01Ch]
push edx
push ebp
push esi
call dword ptr ds:[unk_c9abc8]
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
