.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern unk_c9b8c8:byte
public _HAnimFramesLinkToHierarchy
public loc_7c4fa6
public loc_7c4fbb
public loc_7c4fc7
.text segment byte public use32 'CODE'
_HAnimFramesLinkToHierarchy:
push esi
mov esi, dword ptr [esp + 0Ch]
xor edx, edx
push edi
mov eax, dword ptr [esi + 4]
mov edi, dword ptr [esp + 0Ch]
test eax, eax
jle short loc_7c4fc7
push ebx
xor ecx, ecx
loc_7c4fa6:
mov eax, dword ptr [esi + 010h]
mov ebx, dword ptr ds:[unk_c9b8c8]
add eax, ecx
mov ebx, dword ptr [ebx + edi*1]
cmp ebx, dword ptr [eax]
jne short loc_7c4fbb
mov dword ptr [eax + 0Ch], edi
loc_7c4fbb:
mov eax, dword ptr [esi + 4]
inc edx
add ecx, 010h
cmp edx, eax
jl short loc_7c4fa6
pop ebx
loc_7c4fc7:
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
push esi
push offset _HAnimFramesLinkToHierarchy
push edi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 010h
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
