.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo12GetNumRemapsEv:near
public _ZN8CVehicle13GetRemapIndexEv
public loc_6d0b90
public loc_6d0bb0
public loc_6d0bb7
.text segment byte public use32 'CODE'
_ZN8CVehicle13GetRemapIndexEv:
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
push esi
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, edi
xor esi, esi
call near ptr _ZN17CVehicleModelInfo12GetNumRemapsEv
test eax, eax
jle short loc_6d0bb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d0b90:
movsx ecx, si
mov dx, word ptr [edi + ecx*2 + 02FAh]
cmp dx, word ptr [ebx + 0598h]
je short loc_6d0bb7
mov ecx, edi
inc esi
call near ptr _ZN17CVehicleModelInfo12GetNumRemapsEv
cmp esi, eax
jl short loc_6d0b90
loc_6d0bb0:
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_6d0bb7:
pop edi
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
