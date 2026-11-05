.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_533610:near
public _ZN13CQuadTreeNode10DeleteItemEPv
public loc_552a53
public loc_552a60
public loc_552a66
public loc_552a70
public loc_552a7c
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNode10DeleteItemEPv:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
lea ecx, [esi + 010h]
push edi
je short loc_552a66
loc_552a53:
cmp dword ptr [eax], ebx
je short loc_552a60
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_552a53
jmp short loc_552a66
loc_552a60:
push ebx
call near ptr sub_533610
loc_552a66:
add esi, 014h
mov edi, 4
mov edi, edi
loc_552a70:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_552a7c
push ebx
call near ptr _ZN13CQuadTreeNode10DeleteItemEPv
loc_552a7c:
add esi, 4
dec edi
jne short loc_552a70
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
