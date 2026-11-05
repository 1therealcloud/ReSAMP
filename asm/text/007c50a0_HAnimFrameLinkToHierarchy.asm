.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern unk_c9b8c8:byte
public _HAnimFrameLinkToHierarchy
public loc_7c50c8
public loc_7c50d7
public loc_7c50e3
.text segment byte public use32 'CODE'
_HAnimFrameLinkToHierarchy:
mov eax, dword ptr ds:[unk_c9b8c8]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [eax + ebx*1]
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [edi]
cmp edx, eax
jne short loc_7c50e3
mov eax, dword ptr [ecx + 4]
xor esi, esi
test eax, eax
jle short loc_7c50e3
xor edx, edx
push ebp
loc_7c50c8:
mov eax, dword ptr [ecx + 010h]
add eax, edx
mov ebp, dword ptr [eax]
cmp ebp, dword ptr [edi + 4]
jne short loc_7c50d7
mov dword ptr [eax + 0Ch], ebx
loc_7c50d7:
mov eax, dword ptr [ecx + 4]
inc esi
add edx, 010h
cmp esi, eax
jl short loc_7c50c8
pop ebp
loc_7c50e3:
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
push edi
push offset _HAnimFrameLinkToHierarchy
push ebx
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 010h
mov eax, ebx
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
