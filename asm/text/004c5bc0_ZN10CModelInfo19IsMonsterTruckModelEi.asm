.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN10CModelInfo19IsMonsterTruckModelEi
public loc_4c5bec
public loc_4c5bee
.text segment byte public use32 'CODE'
_ZN10CModelInfo19IsMonsterTruckModelEi:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test ecx, ecx
je short loc_4c5bec
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp al, 6
jne short loc_4c5bec
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 03Ch]
mov eax, 1
cmp edx, eax
je short loc_4c5bee
loc_4c5bec:
xor al, al
loc_4c5bee:
pop esi
ret
.text ends
end
