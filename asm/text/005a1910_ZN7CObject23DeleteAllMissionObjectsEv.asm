.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN7CObject23DeleteAllMissionObjectsEv
public loc_5a1930
public loc_5a194d
public loc_5a1962
public loc_5a196f
.text segment byte public use32 'CODE'
_ZN7CObject23DeleteAllMissionObjectsEv:
push ecx
push ebx
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov ecx, dword ptr [ebx + 8]
push edi
xor edi, edi
test ecx, ecx
mov dword ptr [esp + 8], ecx
jle short loc_5a196f
push ebp
push esi
xor ebp, ebp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a1930:
mov eax, dword ptr [ebx + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_5a1962
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_5a1962
mov al, byte ptr [esi + 013Ch]
cmp al, 2
je short loc_5a194d
cmp al, 6
jne short loc_5a1962
loc_5a194d:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
mov ecx, dword ptr [esp + 010h]
loc_5a1962:
inc edi
add ebp, 019Ch
cmp edi, ecx
jl short loc_5a1930
pop esi
pop ebp
loc_5a196f:
pop edi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
