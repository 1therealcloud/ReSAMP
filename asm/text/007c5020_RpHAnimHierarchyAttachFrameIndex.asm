.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HAnimFrameLinkToHierarchy:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern unk_c9b8c8:byte
public _RpHAnimHierarchyAttachFrameIndex
public loc_7c505a
public loc_7c506a
public loc_7c5075
.text segment byte public use32 'CODE'
_RpHAnimHierarchyAttachFrameIndex:
sub esp, 8
mov eax, dword ptr [esp + 010h]
push ebx
mov edx, dword ptr ds:[unk_c9b8c8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
shl eax, 4
mov ecx, dword ptr [esi + 010h]
mov ebx, dword ptr [esi + 014h]
mov edi, dword ptr [eax + ecx*1]
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 010h], edi
mov eax, dword ptr [edx + ebx*1]
cmp eax, edi
jne short loc_7c5075
mov eax, dword ptr [esi + 4]
xor edx, edx
test eax, eax
jle short loc_7c5075
xor ecx, ecx
loc_7c505a:
mov eax, dword ptr [esi + 010h]
add eax, ecx
cmp dword ptr [eax], edi
jne short loc_7c506a
mov dword ptr [eax + 0Ch], ebx
mov edi, dword ptr [esp + 010h]
loc_7c506a:
mov eax, dword ptr [esi + 4]
inc edx
add ecx, 010h
cmp edx, eax
jl short loc_7c505a
loc_7c5075:
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
lea ecx, [esp + 010h]
push ecx
push offset _HAnimFrameLinkToHierarchy
push ebx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 010h
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
