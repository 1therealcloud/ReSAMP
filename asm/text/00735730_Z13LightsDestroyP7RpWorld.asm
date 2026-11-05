.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RpLightDestroyP7RpLight:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z18RpWorldRemoveLightP7RpWorldP7RpLight:near
extern pAmbient:byte
extern pDirect:byte
extern pExtraDirectionals:byte
public _Z13LightsDestroyP7RpWorld
public loc_735765
public loc_73579c
public loc_7357a8
public loc_7357d1
public loc_7357d9
.text segment byte public use32 'CODE'
_Z13LightsDestroyP7RpWorld:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je near ptr loc_7357d9
mov eax, dword ptr ds:[pAmbient]
test eax, eax
je short loc_735765
push eax
push edi
call near ptr _Z18RpWorldRemoveLightP7RpWorldP7RpLight
mov eax, dword ptr ds:[pAmbient]
push eax
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 0Ch
mov dword ptr ds:[pAmbient], 0
loc_735765:
mov eax, dword ptr ds:[pDirect]
test eax, eax
je short loc_73579c
push eax
push edi
call near ptr _Z18RpWorldRemoveLightP7RpWorldP7RpLight
mov ecx, dword ptr ds:[pDirect]
mov edx, dword ptr [ecx + 4]
push edx
call near ptr _Z14RwFrameDestroyP7RwFrame
mov eax, dword ptr ds:[pDirect]
push eax
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 010h
mov dword ptr ds:[pDirect], 0
loc_73579c:
push ebx
push esi
mov esi, offset pExtraDirectionals
mov ebx, 6
loc_7357a8:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7357d1
push eax
push edi
call near ptr _Z18RpWorldRemoveLightP7RpWorldP7RpLight
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 4]
push edx
call near ptr _Z14RwFrameDestroyP7RwFrame
mov eax, dword ptr [esi]
push eax
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 010h
mov dword ptr [esi], 0
loc_7357d1:
add esi, 4
dec ebx
jne short loc_7357a8
pop esi
pop ebx
loc_7357d9:
mov eax, edi
pop edi
ret
db 090h,090h,090h
.text ends
end
