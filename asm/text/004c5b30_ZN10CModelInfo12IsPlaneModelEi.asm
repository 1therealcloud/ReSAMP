.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN10CModelInfo12IsPlaneModelEi
public loc_4c5b5a
.text segment byte public use32 'CODE'
_ZN10CModelInfo12IsPlaneModelEi:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test ecx, ecx
je short loc_4c5b5a
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp al, 6
jne short loc_4c5b5a
mov ecx, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [ecx + 03Ch], 4
jne short loc_4c5b5a
mov al, 1
pop esi
ret
loc_4c5b5a:
xor al, al
pop esi
ret
db 090h,090h
.text ends
end
