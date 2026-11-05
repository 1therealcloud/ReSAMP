.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CQuadTreeNode__release:near
extern _ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE:byte
extern _ZN18CPtrListSingleLink5FlushEv:near
extern _eh_handler_552520:near
public _ZN13CQuadTreeNodeD2Ev
public loc_552550
public loc_552569
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNodeD2Ev:
push -1
push offset _eh_handler_552520
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov ebp, ecx
push edi
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 01Ch], 0
lea esi, [ebp + 014h]
mov ebx, 4
loc_552550:
mov edi, dword ptr [esi]
test edi, edi
je short loc_552569
mov ecx, edi
call near ptr _ZN13CQuadTreeNodeD2Ev
mov ecx, dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE]
push edi
call near ptr CPool_CQuadTreeNode__release
loc_552569:
add esi, 4
dec ebx
jne short loc_552550
lea ecx, [ebp + 010h]
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN18CPtrListSingleLink5FlushEv
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
