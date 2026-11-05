.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfoC2Ev:near
extern _ZTV17CVehicleModelInfo:byte
public _ZN17CVehicleModelInfoC2Ev
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfoC2Ev:
push esi
push edi
mov esi, ecx
call near ptr _ZN14CBaseModelInfoC2Ev
xor eax, eax
mov dword ptr [esi + 05Ch], eax
mov byte ptr [esi + 02D0h], al
mov byte ptr [esi + 04Eh], al
or eax, 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV17CVehicleModelInfo
mov dword ptr [esi + 0304h], 0FFFFFFFFh
lea edi, [esi + 02D6h]
mov ecx, 9
rep stosd
or eax, 0FFFFFFFFh
mov dword ptr [esi + 02FAh], eax
mov dword ptr [esi + 02FEh], eax
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
