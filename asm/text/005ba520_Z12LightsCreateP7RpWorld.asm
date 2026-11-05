.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpLightCreatei:near
extern _Z13RwFrameCreatev:near
extern _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType:near
extern _Z15RpLightSetColorP7RpLightPK10RwRGBAReal:near
extern _Z15RpWorldAddLightP7RpWorldP7RpLight:near
extern _Z16RpLightSetRadiusP7RpLightf:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern pAmbient:byte
extern pDirect:byte
extern pExtraDirectionals:byte
public _Z12LightsCreateP7RpWorld
public loc_5ba620
public loc_5ba688
.text segment byte public use32 'CODE'
_Z12LightsCreateP7RpWorld:
sub esp, 01Ch
push edi
mov edi, dword ptr [esp + 024h]
test edi, edi
je near ptr loc_5ba688
push ebp
push esi
push 2
call near ptr _Z13RpLightCreatei
mov dword ptr ds:[pAmbient], eax
mov byte ptr [eax + 2], 1
mov ecx, dword ptr ds:[pAmbient]
lea eax, [esp + 01Ch]
push eax
push ecx
mov dword ptr [esp + 024h], 03E800000h
mov dword ptr [esp + 028h], 03E800000h
mov dword ptr [esp + 02Ch], 03E4CCCCDh
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
push 1
call near ptr _Z13RpLightCreatei
mov dword ptr ds:[pDirect], eax
mov byte ptr [eax + 2], 1
mov eax, dword ptr ds:[pDirect]
lea edx, [esp + 028h]
push edx
push eax
mov dword ptr [esp + 030h], 03F800000h
mov dword ptr [esp + 034h], 03F59999Ah
mov dword ptr [esp + 038h], 03EE66666h
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov ecx, dword ptr ds:[pDirect]
push 040000000h
push ecx
call near ptr _Z16RpLightSetRadiusP7RpLightf
call near ptr _Z13RwFrameCreatev
mov edx, dword ptr ds:[pDirect]
mov esi, eax
push esi
push edx
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
push 1
push 043200000h
lea eax, [esp + 03Ch]
push eax
push esi
mov dword ptr [esp + 044h], 03F800000h
mov dword ptr [esp + 048h], 03F800000h
mov dword ptr [esp + 04Ch], 0
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
mov ecx, dword ptr ds:[pAmbient]
push ecx
push edi
call near ptr _Z15RpWorldAddLightP7RpWorldP7RpLight
mov edx, dword ptr ds:[pDirect]
add esp, 040h
push edx
push edi
call near ptr _Z15RpWorldAddLightP7RpWorldP7RpLight
add esp, 8
mov esi, offset pExtraDirectionals
mov ebp, 6
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ba620:
push 1
call near ptr _Z13RpLightCreatei
mov dword ptr [esi], eax
mov byte ptr [eax + 2], 0
mov ecx, dword ptr [esi]
lea eax, [esp + 01Ch]
push eax
push ecx
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 028h], 03F000000h
mov dword ptr [esp + 02Ch], 0
call near ptr _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
mov edx, dword ptr [esi]
push 040000000h
push edx
call near ptr _Z16RpLightSetRadiusP7RpLightf
call near ptr _Z13RwFrameCreatev
push eax
mov eax, dword ptr [esi]
push eax
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov ecx, dword ptr [esi]
push ecx
push edi
call near ptr _Z15RpWorldAddLightP7RpWorldP7RpLight
add esp, 024h
add esi, 4
dec ebp
jne short loc_5ba620
pop esi
pop ebp
mov eax, edi
pop edi
add esp, 01Ch
ret
loc_5ba688:
xor eax, eax
pop edi
add esp, 01Ch
ret
db 090h
.text ends
end
