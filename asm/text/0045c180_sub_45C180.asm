.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef:near
public _sub_45C180
.text segment byte public use32 'CODE'
_sub_45C180:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
push edi
mov esi, ecx
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
mov ecx, dword ptr [esi + 038h]
mov dword ptr [edi + 09C8h], ecx
mov edx, dword ptr [esi + 034h]
mov dword ptr [edi + 09C4h], edx
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
