.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpLightCreatei:near
extern _Z13RwFrameCreatev:near
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _ZN13CShadowCamera6CreateEi:near
extern _ZN13CShadowCamera8SetLightEP7RpLight:near
extern _ZN15CRealTimeShadow7DestroyEv:near
public _ZN15CRealTimeShadow6CreateEibib
public loc_706480
public loc_7064ce
public loc_7064df
public loc_706506
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow6CreateEibib:
sub esp, 010h
push esi
push 1
mov esi, ecx
call near ptr _Z13RpLightCreatei
add esp, 4
test eax, eax
mov dword ptr [esi + 028h], eax
jne short loc_706480
xor al, al
pop esi
add esp, 010h
ret 0Ch
loc_706480:
push edi
lea ecx, [esp + 8]
push ecx
push eax
mov dword ptr [esp + 018h], 03F4CCCCDh
mov dword ptr [esp + 014h], 03F4CCCCDh
mov dword ptr [esp + 010h], 03F4CCCCDh
mov dword ptr [esp + 01Ch], 0
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
call near ptr _Z13RwFrameCreatev
mov edx, dword ptr [esi + 028h]
push eax
push edx
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
add esp, 010h
lea edi, [esi + 8]
push 7
mov ecx, edi
call near ptr _ZN13CShadowCamera6CreateEi
test eax, eax
jne short loc_7064df
loc_7064ce:
mov ecx, esi
call near ptr _ZN15CRealTimeShadow7DestroyEv
pop edi
xor al, al
pop esi
add esp, 010h
ret 0Ch
loc_7064df:
mov eax, dword ptr [esp + 020h]
mov cl, byte ptr [esp + 024h]
mov dword ptr [esi + 01Ch], eax
mov al, byte ptr [esp + 01Ch]
test al, al
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 020h], cl
je short loc_706506
push 6
lea ecx, [esi + 014h]
call near ptr _ZN13CShadowCamera6CreateEi
test eax, eax
je short loc_7064ce
loc_706506:
mov edx, dword ptr [esi + 028h]
push edx
mov ecx, edi
call near ptr _ZN13CShadowCamera8SetLightEP7RpLight
pop edi
mov al, 1
pop esi
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
