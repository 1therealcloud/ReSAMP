.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel31CalculateWavesOnlyForCoordinateEiiffPf:near
public _ZN11CWaterLevel15AddWaveToResultEiiPfff
.text segment byte public use32 'CODE'
_ZN11CWaterLevel15AddWaveToResultEiiPfff:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push ecx
call near ptr _ZN11CWaterLevel31CalculateWavesOnlyForCoordinateEiiffPf
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
