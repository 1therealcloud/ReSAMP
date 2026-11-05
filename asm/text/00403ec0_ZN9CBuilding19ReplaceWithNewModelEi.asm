.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
public _ZN9CBuilding19ReplaceWithNewModelEi
public loc_403ef0
.text segment byte public use32 'CODE'
_ZN9CBuilding19ReplaceWithNewModelEi:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 020h]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [ecx + 8], 0
jne short loc_403ef0
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
mov dx, word ptr [esp + 0Ch]
add esp, 4
mov word ptr [esi + 022h], dx
pop esi
ret 4
loc_403ef0:
mov ax, word ptr [esp + 8]
mov word ptr [esi + 022h], ax
pop esi
ret 4
db 090h,090h,090h
.text ends
end
