.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public _RwV2dLength
public loc_7edc50
.text segment byte public use32 'CODE'
_RwV2dLength:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
fstp st(0)
test eax, eax
fstp st(0)
je short loc_7edc50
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
loc_7edc50:
fld dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
