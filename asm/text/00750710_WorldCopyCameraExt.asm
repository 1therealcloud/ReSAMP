.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925a4:byte
public _WorldCopyCameraExt
public loc_75074f
public loc_750753
.text segment byte public use32 'CODE'
_WorldCopyCameraExt:
mov ecx, dword ptr ds:[unk_c925a4]
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push edi
lea eax, [ecx + esi*1]
add ecx, edx
xor edx, edx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
mov edi, dword ptr [ecx + 0Ch]
cmp edi, edx
je short loc_750753
mov eax, dword ptr ds:[unk_c925a4]
push ebx
lea ebx, [eax + esi*1]
mov eax, dword ptr [esi + 4]
cmp eax, edx
je short loc_75074f
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_75074f:
mov dword ptr [ebx + 0Ch], edi
pop ebx
loc_750753:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
