.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925a4:byte
public _WorldAddClumpCamera
public loc_75144a
.text segment byte public use32 'CODE'
_WorldAddClumpCamera:
mov eax, dword ptr ds:[unk_c925a4]
push esi
mov esi, dword ptr [esp + 8]
push edi
lea edi, [eax + esi*1]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75144a
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [esp + 014h]
add esp, 4
mov dword ptr [edi + 0Ch], ecx
mov eax, esi
pop edi
pop esi
ret
loc_75144a:
mov edx, dword ptr [esp + 010h]
mov eax, esi
mov dword ptr [edi + 0Ch], edx
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
