.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z24_rwFrameSyncHierarchyLTMP7RwFrame:near
public _Z13RwFrameGetLTMP7RwFrame
public loc_7f09aa
.text segment byte public use32 'CODE'
_Z13RwFrameGetLTMP7RwFrame:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0A0h]
test byte ptr [eax + 3], 1
je short loc_7f09aa
push eax
call near ptr _Z24_rwFrameSyncHierarchyLTMP7RwFrame
add esp, 4
loc_7f09aa:
lea eax, [esi + 050h]
pop esi
ret
db 090h
.text ends
end
