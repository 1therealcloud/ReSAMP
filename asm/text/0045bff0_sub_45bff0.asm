.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef:near
extern _ZN5CBike19CalculateLeanMatrixEv:near
extern unk_858b38:byte
public sub_45bff0
.text segment byte public use32 'CODE'
sub_45bff0:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push edi
push eax
push esi
mov edi, ecx
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
movsx ecx, byte ptr [edi + 035h]
mov edx, dword ptr [esi]
mov dword ptr [esp + 010h], ecx
mov ecx, esi
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esp + 010h]
call dword ptr [edx + 0BCh]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], ecx
movsx edx, byte ptr [edi + 034h]
mov eax, dword ptr [esi]
mov dword ptr [esp + 010h], edx
mov ecx, esi
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esp + 010h]
call dword ptr [eax + 0BCh]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
mov byte ptr [esi + 05C8h], 0
call near ptr _ZN5CBike19CalculateLeanMatrixEv
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
