.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWaterManager__NumWaterZonePolys:byte
extern _ZN11CWaterLevel23m_QuadsAndTrianglesListE:byte
extern unk_c215f8:byte
extern unk_c215fa:byte
extern unk_c215fc:byte
extern unk_c21b70:byte
public CWaterManager__AddWaterPolyToZone
public loc_6e5788
public loc_6e57bf
.text segment byte public use32 'CODE'
CWaterManager__AddWaterPolyToZone:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
mov dx, word ptr [ecx*2 + unk_c21b70]
mov ax, dx
shr ax, 0Eh
test ax, ax
jne short loc_6e5788
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
shl edx, 0Eh
or edx, eax
mov word ptr [ecx*2 + unk_c21b70], dx
ret
loc_6e5788:
db 066h,03Dh,02h,00h ; cmp ax, 2
je short loc_6e57bf
db 066h,03Dh,01h,00h ; cmp ax, 1
je short loc_6e57bf
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[CWaterManager__NumWaterZonePolys]
mov edx, dword ptr [esp + 0Ch]
shl ecx, 0Eh
or ecx, edx
mov word ptr [eax*2 + _ZN11CWaterLevel23m_QuadsAndTrianglesListE], cx
mov word ptr [eax*2 + unk_c215f8], 0
inc eax
mov dword ptr ds:[CWaterManager__NumWaterZonePolys], eax
ret
loc_6e57bf:
mov eax, dword ptr ds:[CWaterManager__NumWaterZonePolys]
mov word ptr [eax*2 + unk_c215f8], dx
mov edx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
shl edx, 0Eh
or edx, esi
mov word ptr [eax*2 + unk_c215fa], dx
mov edx, eax
mov word ptr [eax*2 + unk_c215fc], 0
or edx, 0C000h
add eax, 3
mov dword ptr ds:[CWaterManager__NumWaterZonePolys], eax
pop esi
mov word ptr [ecx*2 + unk_c21b70], dx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
