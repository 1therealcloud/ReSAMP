.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c6UpdateEP8RwCameraf:near
extern _ZN11FxManager_c15CalcFrustumInfoEP8RwCamera:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN12FxSystemBP_c6UpdateEf:near
public _ZN11FxManager_c6UpdateEP8RwCameraf
public loc_4a9aa0
public loc_4a9aaf
public loc_4a9ab7
public loc_4a9ad3
public loc_4a9ada
.text segment byte public use32 'CODE'
_ZN11FxManager_c6UpdateEP8RwCameraf:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push eax
mov ebx, ecx
call near ptr _ZN11FxManager_c15CalcFrustumInfoEP8RwCamera
mov esi, dword ptr [ebx]
test esi, esi
mov ebp, dword ptr [esp + 014h]
je short loc_4a9aaf
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4a9aa0:
push ebp
mov ecx, esi
call near ptr _ZN12FxSystemBP_c6UpdateEf
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_4a9aa0
loc_4a9aaf:
mov esi, dword ptr [ebx + 0Ch]
test esi, esi
je short loc_4a9ada
push edi
loc_4a9ab7:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esi + 4]
push ebp
push ecx
mov ecx, esi
call near ptr _ZN10FxSystem_c6UpdateEP8RwCameraf
test al, al
je short loc_4a9ad3
push esi
mov ecx, ebx
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
loc_4a9ad3:
test edi, edi
mov esi, edi
jne short loc_4a9ab7
pop edi
loc_4a9ada:
pop esi
pop ebp
pop ebx
ret 8
.text ends
end
