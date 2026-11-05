.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z15RpLightSetColorP7RpLightPK10RwRGBAReal
public loc_751ad6
.text segment byte public use32 'CODE'
_Z15RpLightSetColorP7RpLightPK10RwRGBAReal:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [eax]
lea edx, [ecx + 018h]
mov esi, edx
mov dword ptr [esi], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [esi + 4], edi
mov edi, dword ptr [eax + 8]
mov dword ptr [esi + 8], edi
mov eax, dword ptr [eax + 0Ch]
pop edi
mov dword ptr [esi + 0Ch], eax
pop esi
fld dword ptr [edx]
fcomp dword ptr [ecx + 01Ch]
fnstsw ax
test ah, 044h
jp short loc_751ad6
fld dword ptr [edx]
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 044h
jp short loc_751ad6
mov byte ptr [ecx + 3], 1
mov eax, ecx
ret
loc_751ad6:
mov byte ptr [ecx + 3], 0
mov eax, ecx
ret
db 090h,090h,090h
.text ends
end
