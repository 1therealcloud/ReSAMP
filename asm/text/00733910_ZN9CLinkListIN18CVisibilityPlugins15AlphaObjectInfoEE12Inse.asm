.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
public loc_733920
public loc_733934
public loc_73397c
.text segment byte public use32 'CODE'
_ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:
mov edx, dword ptr [ecx + 010h]
push esi
mov esi, dword ptr [esp + 8]
push edi
lea edi, [ecx + 014h]
cmp edx, edi
je short loc_733934
loc_733920:
fld dword ptr [edx + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 1
je short loc_733934
mov edx, dword ptr [edx + 010h]
cmp edx, edi
jne short loc_733920
loc_733934:
mov eax, dword ptr [ecx + 038h]
add ecx, 03Ch
cmp eax, ecx
je short loc_73397c
mov edi, dword ptr [esi]
mov ecx, eax
mov dword ptr [ecx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [ecx + 8], esi
mov ecx, dword ptr [eax + 010h]
mov esi, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], esi
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
mov dword ptr [ecx + 010h], esi
mov edx, dword ptr [edx + 0Ch]
mov ecx, dword ptr [edx + 010h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [edx + 010h]
mov dword ptr [ecx + 0Ch], eax
pop edi
mov dword ptr [eax + 0Ch], edx
mov dword ptr [edx + 010h], eax
pop esi
ret 4
loc_73397c:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
