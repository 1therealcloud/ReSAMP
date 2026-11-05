.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925a8:byte
public _WorldAddClumpAtomic
public loc_7513b9
.text segment byte public use32 'CODE'
_WorldAddClumpAtomic:
mov eax, dword ptr ds:[unk_c925a8]
push esi
mov esi, dword ptr [esp + 8]
push edi
lea edi, [eax + esi*1]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_7513b9
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [esp + 014h]
add esp, 4
mov dword ptr [edi], ecx
mov eax, esi
pop edi
pop esi
ret
loc_7513b9:
mov edx, dword ptr [esp + 010h]
mov eax, esi
mov dword ptr [edi], edx
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
