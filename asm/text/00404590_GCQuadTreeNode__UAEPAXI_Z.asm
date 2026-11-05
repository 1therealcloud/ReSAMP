.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNodeD2Ev:near
extern _ZN13CQuadTreeNodedlEPv:near
public ??_GCQuadTreeNode@@UAEPAXI@Z
public loc_4045a8
.text segment byte public use32 'CODE'
??_GCQuadTreeNode@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr _ZN13CQuadTreeNodeD2Ev
test byte ptr [esp + 8], 1
je short loc_4045a8
push esi
call near ptr _ZN13CQuadTreeNodedlEPv
add esp, 4
loc_4045a8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
