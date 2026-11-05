.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpWorldSectorForAllLocalLights
public loc_74ef7a
public loc_74ef8e
public loc_74ef94
.text segment byte public use32 'CODE'
__rpWorldSectorForAllLocalLights:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 040h]
mov eax, dword ptr [eax + 040h]
cmp eax, edi
je short loc_74ef94
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_74ef7a:
mov esi, dword ptr [eax]
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_74ef8e
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74ef94
loc_74ef8e:
cmp esi, edi
mov eax, esi
jne short loc_74ef7a
loc_74ef94:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h
.text ends
end
