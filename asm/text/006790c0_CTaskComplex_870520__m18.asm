.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
public CTaskComplex_870520__m18
public loc_6790ef
public loc_67910f
public loc_679116
.text segment byte public use32 'CODE'
CTaskComplex_870520__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_679116
mov eax, dword ptr [esi + 018h]
cmp eax, -1
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_6790ef
push eax
mov eax, dword ptr [edi + 018h]
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_6790ef
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_6790ef:
mov eax, dword ptr [esi + 01Ch]
cmp eax, -1
je short loc_67910f
mov ecx, dword ptr [edi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_67910f
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_67910f:
pop edi
mov al, 1
pop esi
ret 0Ch
loc_679116:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
