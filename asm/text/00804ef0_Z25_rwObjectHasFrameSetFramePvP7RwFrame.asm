.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _Z25_rwObjectHasFrameSetFramePvP7RwFrame
public loc_804f0c
public loc_804f3a
.text segment byte public use32 'CODE'
_Z25_rwObjectHasFrameSetFramePvP7RwFrame:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_804f0c
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax], edx
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 4], edx
loc_804f0c:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov dword ptr [ecx + 4], esi
je short loc_804f3a
lea eax, [esi + 090h]
push edi
lea edx, [ecx + 8]
push esi
mov edi, dword ptr [eax]
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [edx], edi
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax], edx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
pop edi
loc_804f3a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
