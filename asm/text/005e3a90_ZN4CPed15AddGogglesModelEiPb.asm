.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN4CPed18RemoveGogglesModelEv:near
public _ZN4CPed15AddGogglesModelEiPb
public loc_5e3ab3
public loc_5e3ad5
.text segment byte public use32 'CODE'
_ZN4CPed15AddGogglesModelEiPb:
mov eax, dword ptr [esp + 4]
cmp eax, -1
push esi
mov esi, ecx
je short loc_5e3ad5
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi + 04FCh]
test eax, eax
je short loc_5e3ab3
call near ptr _ZN4CPed18RemoveGogglesModelEv
loc_5e3ab3:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 02Ch]
mov ecx, edi
mov dword ptr [esi + 04FCh], eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 0500h], eax
mov byte ptr [eax], 1
pop edi
loc_5e3ad5:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
