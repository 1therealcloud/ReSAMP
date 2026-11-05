.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN10CModelInfo18IsVehicleModelTypeEi
public loc_4c5c8f
public loc_4c5cab
.text segment byte public use32 'CODE'
_ZN10CModelInfo18IsVehicleModelTypeEi:
mov eax, dword ptr [esp + 4]
cmp eax, 04E20h
jl short loc_4c5c8f
or eax, 0FFFFFFFFh
ret
loc_4c5c8f:
push esi
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test esi, esi
je short loc_4c5cab
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp al, 6
jne short loc_4c5cab
mov eax, dword ptr [esi + 03Ch]
pop esi
ret
loc_4c5cab:
or eax, 0FFFFFFFFh
pop esi
ret
.text ends
end
