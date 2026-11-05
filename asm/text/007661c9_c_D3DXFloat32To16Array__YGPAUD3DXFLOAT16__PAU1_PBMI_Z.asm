.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z
public loc_7661d8
public loc_766202
public loc_766233
public loc_766242
public loc_766247
public loc_766254
.text segment byte public use32 'CODE'
?c_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z:
mov eax, dword ptr [esp + 4]
push edi
xor edi, edi
cmp dword ptr [esp + 010h], edi
jbe short loc_766254
push ebx
push esi
loc_7661d8:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [ecx + edi*4]
mov esi, edx
shr esi, 010h
and edx, 07FFFFFFFh
and esi, 08000h
cmp edx, 047FFEFFFh
jbe short loc_766202
or esi, 07FFFh
mov ecx, esi
jmp short loc_766247
loc_766202:
cmp edx, 038800000h
jae short loc_766233
mov ebx, edx
push 071h
and edx, 07FFFFFh
shr ebx, 017h
pop ecx
sub ecx, ebx
or edx, 0800000h
shr edx, cl
mov ecx, edx
shr ecx, 0Dh
and ecx, 1
lea ecx, [ecx + edx*1 + 0FFFh]
jmp short loc_766242
loc_766233:
mov ecx, edx
shr ecx, 0Dh
and ecx, 1
lea ecx, [ecx + edx*1 - 037FFF001h]
loc_766242:
shr ecx, 0Dh
or ecx, esi
loc_766247:
mov word ptr [eax + edi*2], cx
inc edi
cmp edi, dword ptr [esp + 018h]
jb short loc_7661d8
pop esi
pop ebx
loc_766254:
pop edi
ret 0Ch
.text ends
end
