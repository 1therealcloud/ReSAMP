.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts17BuildingSwapArrayE:byte
extern _ZN9CBuilding19ReplaceWithNewModelEi:near
public _ZN11CTheScripts17UndoBuildingSwapsEv
public loc_4812a0
public loc_4812bb
.text segment byte public use32 'CODE'
_ZN11CTheScripts17UndoBuildingSwapsEv:
push ebx
push esi
push edi
mov esi, offset _ZN11CTheScripts17BuildingSwapArrayE
mov ebx, 019h
or edi, 0FFFFFFFFh
loc_4812a0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4812bb
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN9CBuilding19ReplaceWithNewModelEi
mov dword ptr [esi], 0
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
loc_4812bb:
add esi, 0Ch
dec ebx
jne short loc_4812a0
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
