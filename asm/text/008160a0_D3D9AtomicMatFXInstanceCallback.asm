.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9GeometryGetUsageFlags:near
extern _RpD3D9GeometrySetUsageFlags:near
extern unk_c9ab74:byte
extern unk_c9abc0:byte
extern unk_c9abc4:byte
public _D3D9AtomicMatFXInstanceCallback
public loc_8160ba
public loc_8160d4
public loc_8160f5
public loc_8160fe
.text segment byte public use32 'CODE'
_D3D9AtomicMatFXInstanceCallback:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 8]
test eax, eax
jne short loc_8160fe
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov ebp, dword ptr [edi + 4]
add edi, 048h
loc_8160ba:
mov eax, dword ptr [edi]
mov ecx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_8160f5
mov eax, dword ptr [eax + 030h]
dec eax
je short loc_8160d4
sub eax, 2
jne short loc_8160f5
loc_8160d4:
mov eax, dword ptr ds:[unk_c9abc0]
test eax, eax
je short loc_8160f5
mov esi, dword ptr [ebx + 018h]
push esi
call near ptr _RpD3D9GeometryGetUsageFlags
or eax, 010000h
push eax
push esi
call near ptr _RpD3D9GeometrySetUsageFlags
add esp, 0Ch
loc_8160f5:
add edi, 024h
dec ebp
jne short loc_8160ba
pop edi
pop esi
pop ebp
loc_8160fe:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
push ebx
call dword ptr ds:[unk_c9abc4]
add esp, 0Ch
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
