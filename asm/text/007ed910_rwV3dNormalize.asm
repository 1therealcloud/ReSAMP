.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public __rwV3dNormalize
public loc_7ed980
.text segment byte public use32 'CODE'
__rwV3dNormalize:
mov eax, dword ptr [esp + 8]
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
fstp dword ptr [esp + 8]
mov ecx, dword ptr [esp + 8]
fstp st(0)
fstp st(0)
test ecx, ecx
fstp st(0)
je short loc_7ed980
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov ecx, dword ptr [edx + ecx*1 + 4]
mov edx, dword ptr [esp + 8]
add edx, 0800h
mov dword ptr [esp + 8], edx
mov edx, dword ptr [esp + 8]
shr edx, 0Ch
and edx, 0FFFh
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [esp + 8]
not edx
shr edx, 1
and edx, 03FC00000h
add ecx, edx
mov dword ptr [esp + 8], ecx
loc_7ed980:
fld dword ptr [esp + 8]
fmul dword ptr [eax]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [ecx]
fld dword ptr [eax + 4]
fmul dword ptr [esp + 8]
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [esp + 8]
fstp dword ptr [ecx + 8]
fld dword ptr [esp + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
