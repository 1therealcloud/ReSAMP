.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile9PreRenderEv:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN7CMatrix10SetRotateYEf:near
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6cead0:near
extern unk_8d3454:byte
public _ZN9CQuadBike9PreRenderEv
public loc_6cebf0
public loc_6cec6f
public loc_6cece6
.text segment byte public use32 'CODE'
_ZN9CQuadBike9PreRenderEv:
push -1
push offset _eh_handler_6cead0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 064h
push esi
push edi
mov esi, ecx
call near ptr _ZN11CAutomobile9PreRenderEv
movsx eax, word ptr [esi + 022h]
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
push 0
lea ecx, [esp + 01Ch]
push ecx
push 1
mov ecx, edi
mov dword ptr [esp + 080h], 0
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 0844h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esi + 083Ch]
mov eax, dword ptr [esi + 0688h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
push 0
lea ecx, [esp + 01Ch]
push ecx
push 0
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esi + 0684h]
test eax, eax
je short loc_6cebf0
push 0
add eax, 010h
push eax
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0838h]
fsub dword ptr [esp + 020h]
mov edx, dword ptr [esp + 054h]
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 05Ch]
fabs
mov eax, dword ptr [esp + 058h]
fpatan
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 014h], ecx
lea ecx, [esp + 024h]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
push edx
call near ptr _ZN7CMatrix10SetRotateYEf
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 0Ch]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 05Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6cebf0:
mov eax, dword ptr [esi + 0680h]
test eax, eax
je short loc_6cec6f
push 0
add eax, 010h
push eax
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 0840h]
fsub dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 058h]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 054h]
fabs
mov edx, dword ptr [esp + 05Ch]
fpatan
push ecx
mov dword ptr [esp + 014h], ecx
lea ecx, [esp + 028h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edx
fchs
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateYEf
fld dword ptr [esp + 054h]
lea ecx, [esp + 024h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 05Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6cec6f:
mov eax, dword ptr [esi + 068Ch]
test eax, eax
je short loc_6cece6
push 0
add eax, 010h
push eax
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr ds:[unk_8d3454]
mov ecx, dword ptr [esp + 058h]
fmul dword ptr [esi + 09A0h]
mov eax, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 05Ch]
push ecx
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp]
lea ecx, [esp + 028h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], edx
call near ptr _ZN7CMatrix10SetRotateZEf
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 0Ch]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 05Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6cece6:
lea ecx, [esp + 024h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 06Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 070h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
