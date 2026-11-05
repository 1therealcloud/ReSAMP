.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo16SetVehicleColourEhhhh:near
extern _ZN17CVehicleModelInfo16ms_pRemapTextureE:byte
extern _ZN7CEntity6RenderEv:near
public _ZN7CObject6RenderEv
public loc_59f1ea
public loc_59f1f2
.text segment byte public use32 'CODE'
_ZN7CObject6RenderEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0140h]
test ecx, 02000000h
jne short loc_59f1f2
mov ax, word ptr [esi + 014Ah]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_59f1ea
cmp byte ptr [esi + 013Ch], 3
jne short loc_59f1ea
test cl, cl
jns short loc_59f1ea
mov edx, dword ptr [esi + 016Ch]
movsx eax, ax
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr ds:[_ZN17CVehicleModelInfo16ms_pRemapTextureE], edx
xor eax, eax
mov al, byte ptr [esi + 014Fh]
xor edx, edx
mov dl, byte ptr [esi + 014Eh]
push eax
xor eax, eax
mov al, byte ptr [esi + 014Dh]
push edx
xor edx, edx
mov dl, byte ptr [esi + 014Ch]
push eax
push edx
call near ptr _ZN17CVehicleModelInfo16SetVehicleColourEhhhh
loc_59f1ea:
mov ecx, esi
pop esi
jmp near ptr _ZN7CEntity6RenderEv
loc_59f1f2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
