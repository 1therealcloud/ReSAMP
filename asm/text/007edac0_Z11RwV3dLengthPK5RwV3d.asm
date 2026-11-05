.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public _Z11RwV3dLengthPK5RwV3d
public loc_7edb2b
.text segment byte public use32 'CODE'
_Z11RwV3dLengthPK5RwV3d:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [eax + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
fstp st(0)
fstp st(0)
test eax, eax
fstp st(0)
je short loc_7edb2b
mov edx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97934]
add edx, 0800h
mov dword ptr [esp + 4], edx
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [esp + 4]
shr ecx, 0Ch
and ecx, 0FFFh
mov edx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esp + 4]
shr eax, 1
and eax, 03FC00000h
add edx, eax
mov dword ptr [esp + 4], edx
loc_7edb2b:
fld dword ptr [esp + 4]
ret
.text ends
end
