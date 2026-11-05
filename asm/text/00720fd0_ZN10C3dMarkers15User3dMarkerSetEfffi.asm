.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern unk_c8025c:byte
extern unk_c80260:byte
extern unk_c80264:byte
extern unk_c80268:byte
extern unk_c8026c:byte
extern unk_c80270:byte
extern unk_c802e4:byte
public _ZN10C3dMarkers15User3dMarkerSetEfffi
public loc_720fe0
public loc_720ff6
public loc_721000
.text segment byte public use32 'CODE'
_ZN10C3dMarkers15User3dMarkerSetEfffi:
push ecx
push edi
xor edi, edi
mov eax, offset _ZN10C3dMarkers16ms_user3dMarkersE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_720fe0:
cmp byte ptr [eax], 0
je short loc_720ff6
add eax, 01Ch
inc edi
cmp eax, offset unk_c802e4
jl short loc_720fe0
or eax, 0FFFFFFFFh
pop edi
pop ecx
ret
loc_720ff6:
cmp edi, -1
jne short loc_721000
or eax, edi
pop edi
pop ecx
ret
loc_721000:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push ebx
mov ebx, dword ptr [esp + 01Ch]
push esi
mov esi, edi
imul esi, esi, 01Ch
mov dword ptr [esi + unk_c8025c], eax
push ebx
lea eax, [esp + 010h]
mov dword ptr [esi + unk_c80260], ecx
push eax
mov ecx, offset HudColour
mov dword ptr [esi + unk_c80264], edx
call near ptr _ZN11CHudColours7GetRGBAEh
movzx ecx, byte ptr [eax]
push ebx
lea edx, [esp + 010h]
mov dword ptr [esi + unk_c80268], ecx
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
movzx eax, byte ptr [eax + 1]
push ebx
lea ecx, [esp + 010h]
push ecx
mov ecx, offset HudColour
mov dword ptr [esi + unk_c8026c], eax
call near ptr _ZN11CHudColours7GetRGBAEh
movzx edx, byte ptr [eax + 2]
mov dword ptr [esi + unk_c80270], edx
mov byte ptr [esi + _ZN10C3dMarkers16ms_user3dMarkersE], 1
pop esi
pop ebx
mov eax, edi
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
