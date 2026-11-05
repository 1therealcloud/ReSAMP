.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CQuadTreeNode__constructor:near
extern _ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE:byte
extern _Znwj:near
extern _eh_handler_552c00:near
extern aQuadtreenodes:byte
public _ZN13CQuadTreeNode8InitPoolEv
public loc_552c5e
public loc_552c65
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNode8InitPoolEv:
push -1
push offset _eh_handler_552c00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE]
test eax, eax
jne short loc_552c65
push 014h
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_552c5e
push offset aQuadtreenodes
push 0190h
mov ecx, eax
call near ptr _CPool_CQuadTreeNode__constructor
mov dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_552c5e:
xor eax, eax
mov dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE], eax
loc_552c65:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
