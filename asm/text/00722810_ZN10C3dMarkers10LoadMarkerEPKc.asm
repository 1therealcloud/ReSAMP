.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpClumpCreatev:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z18RwFrameSetIdentityP7RwFrame:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN14CBaseModelInfo6AddRefEv:near
public _ZN10C3dMarkers10LoadMarkerEPKc
.text segment byte public use32 'CODE'
_ZN10C3dMarkers10LoadMarkerEPKc:
push ecx
mov ecx, dword ptr [esp + 8]
push ebx
push esi
push edi
lea eax, [esp + 0Ch]
push eax
push ecx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov edx, dword ptr [esp + 014h]
push 2
push edx
mov esi, eax
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr [esi]
add esp, 014h
mov ecx, esi
call dword ptr [eax + 02Ch]
mov ecx, esi
mov edi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
call near ptr _Z13RpClumpCreatev
mov ebx, dword ptr [edi + 4]
push ebx
mov esi, eax
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push edi
push esi
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
add esp, 0Ch
pop edi
mov dword ptr [esi + 4], ebx
mov eax, esi
pop esi
pop ebx
pop ecx
ret
db 090h
.text ends
end
