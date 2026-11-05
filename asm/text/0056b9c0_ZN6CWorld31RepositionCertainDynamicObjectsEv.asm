.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CWorld19RepositionOneObjectEP7CEntity:near
public _ZN6CWorld31RepositionCertainDynamicObjectsEv
public loc_56b9d5
public loc_56b9f3
public loc_56b9f8
.text segment byte public use32 'CODE'
_ZN6CWorld31RepositionCertainDynamicObjectsEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
push esi
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_56b9f8
push edi
mov edi, esi
imul edi, edi, 038h
loc_56b9d5:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 038h
test cl, cl
js short loc_56b9f3
mov eax, dword ptr [ebx]
add eax, edi
je short loc_56b9f3
push eax
call near ptr _ZN6CWorld19RepositionOneObjectEP7CEntity
add esp, 4
loc_56b9f3:
test esi, esi
jne short loc_56b9d5
pop edi
loc_56b9f8:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
