.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveC2EP8CVehiclefii:near
extern __vt__CTaskComplexDriveToPoint:byte
public _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
.text segment byte public use32 'CODE'
_ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 0Ch]
push esi
push eax
mov eax, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [esp + 01Ch]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset __vt__CTaskComplexDriveToPoint
mov eax, dword ptr [edx]
lea ecx, [esi + 024h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], ecx
mov byte ptr [esi + 038h], 0
mov eax, esi
pop esi
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
