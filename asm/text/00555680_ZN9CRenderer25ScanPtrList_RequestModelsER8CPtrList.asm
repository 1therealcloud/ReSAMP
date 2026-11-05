.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CRenderer16ms_fFarClipPlaneE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf:near
extern unk_b745c4:byte
public _ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList
public loc_555690
public loc_5556d2
public loc_5556d7
.text segment byte public use32 'CODE'
_ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList:
mov eax, dword ptr [esp + 4]
push edi
mov edi, dword ptr [eax]
test edi, edi
je short loc_5556d7
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_555690:
mov esi, dword ptr [edi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov edi, dword ptr [edi + 4]
je short loc_5556d2
mov word ptr [esi + 02Ch], ax
mov ecx, dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE]
push ecx
push offset _ZN9CRenderer20ms_vecCameraPositionE
push esi
call near ptr _ZN9CRenderer21ShouldModelBeStreamedEP7CEntityRK7CVectorf
add esp, 0Ch
test al, al
je short loc_5556d2
mov edx, dword ptr ds:[unk_b745c4]
movsx eax, word ptr [esi + 022h]
push edx
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_5556d2:
test edi, edi
jne short loc_555690
pop esi
loc_5556d7:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
