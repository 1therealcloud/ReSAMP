.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _sub_53C3E0:near
public _sub_53C440
public loc_53c45d
public loc_53c486
public loc_53c496
.text segment byte public use32 'CODE'
_sub_53C440:
push esi
mov esi, dword ptr [esp + 8]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
jne short loc_53c45d
xor al, al
pop esi
ret
loc_53c45d:
cmp word ptr [eax + 8], 1
push edi
mov edi, dword ptr [esi + 018h]
jg short loc_53c496
mov esi, dword ptr [eax + 01Ch]
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _sub_53C3E0
add esp, 4
test eax, eax
je short loc_53c496
mov ecx, dword ptr [edi + 018h]
cmp ecx, dword ptr [esi + 018h]
jne short loc_53c486
mov dword ptr [edi + 018h], eax
loc_53c486:
mov dword ptr [esi + 018h], eax
mov al, byte ptr [esp + 010h]
test al, al
je short loc_53c496
pop edi
mov al, 1
pop esi
ret
loc_53c496:
pop edi
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
