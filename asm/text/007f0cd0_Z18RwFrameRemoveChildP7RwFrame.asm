.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _rwSetHierarchyRoot:near
public _Z18RwFrameRemoveChildP7RwFrame
public loc_7f0cef
public loc_7f0cf9
public loc_7f0d05
public loc_7f0d11
public loc_7f0d2d
public loc_7f0d41
public loc_7f0da1
.text segment byte public use32 'CODE'
_Z18RwFrameRemoveChildP7RwFrame:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr [eax + 098h]
cmp edx, ecx
jne short loc_7f0cef
mov edx, dword ptr [ecx + 09Ch]
mov dword ptr [eax + 098h], edx
jmp short loc_7f0d11
loc_7f0cef:
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
je short loc_7f0d05
loc_7f0cf9:
mov edx, eax
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
jne short loc_7f0cf9
loc_7f0d05:
mov eax, dword ptr [ecx + 09Ch]
mov dword ptr [edx + 09Ch], eax
loc_7f0d11:
mov edx, dword ptr [ecx + 098h]
push esi
xor esi, esi
mov dword ptr [ecx + 0A0h], ecx
cmp edx, esi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 09Ch], esi
je short loc_7f0d41
loc_7f0d2d:
push ecx
push edx
call near ptr _rwSetHierarchyRoot
mov edx, dword ptr [edx + 09Ch]
add esp, 8
cmp edx, esi
jne short loc_7f0d2d
loc_7f0d41:
mov edx, dword ptr [ecx + 0A0h]
xor eax, eax
mov al, byte ptr [edx + 3]
test al, 3
jne short loc_7f0da1
mov esi, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esi + 0BCh]
mov dword ptr [edx + 8], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ecx + 0A0h]
add edx, 0BCh
mov dword ptr [esi + 0Ch], edx
mov esi, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr [esi + 0BCh]
add edx, 8
mov dword ptr [esi + 4], edx
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr ds:[_RwEngineInstance]
add edx, 8
mov dword ptr [esi + 0BCh], edx
loc_7f0da1:
mov edx, dword ptr [ecx + 0A0h]
or al, 3
pop esi
mov byte ptr [edx + 3], al
mov al, byte ptr [ecx + 3]
or al, 0Ch
mov byte ptr [ecx + 3], al
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
