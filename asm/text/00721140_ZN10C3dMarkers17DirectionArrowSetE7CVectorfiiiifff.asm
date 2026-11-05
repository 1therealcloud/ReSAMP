.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b3c:byte
extern unk_c802e8:byte
extern unk_c802ec:byte
extern unk_c802f0:byte
extern unk_c802f4:byte
extern unk_c802f8:byte
extern unk_c802fc:byte
extern unk_c80300:byte
extern unk_c80304:byte
extern unk_c80308:byte
extern unk_c8030c:byte
extern unk_c80310:byte
extern unk_c80314:byte
extern unk_c803d8:byte
public _ZN10C3dMarkers17DirectionArrowSetE7CVectorfiiiifff
public loc_721147
public loc_721158
public loc_7211e2
.text segment byte public use32 'CODE'
_ZN10C3dMarkers17DirectionArrowSetE7CVectorfiiiifff:
xor ecx, ecx
mov eax, offset unk_c802e8
loc_721147:
cmp byte ptr [eax], 0
je short loc_721158
add eax, 030h
inc ecx
cmp eax, offset unk_c803d8
jl short loc_721147
ret
loc_721158:
cmp ecx, -1
je near ptr loc_7211e2
mov edx, dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858b3c]
lea eax, [ecx + ecx*2]
mov ecx, dword ptr [esp + 4]
shl eax, 4
mov dword ptr [eax + unk_c802ec], ecx
fstp dword ptr [eax + unk_c802f4]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + unk_c802f0], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + unk_c802f8], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + unk_c802fc], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + unk_c80300], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_c80304], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + unk_c80308], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + unk_c8030c], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + unk_c80310], ecx
mov dword ptr [eax + unk_c80314], edx
mov byte ptr [eax + unk_c802e8], 1
loc_7211e2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
