.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public __rwSqrt
public loc_7edb7f
.text segment byte public use32 'CODE'
__rwSqrt:
mov eax, dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7edb7f
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov eax, dword ptr [edx + ecx*1]
mov ecx, dword ptr [esp + 4]
add ecx, 0800h
mov dword ptr [esp + 4], ecx
mov edx, dword ptr [esp + 4]
shr edx, 0Ch
and edx, 0FFFh
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [esp + 4]
shr ecx, 1
and ecx, 03FC00000h
add eax, ecx
mov dword ptr [esp + 4], eax
loc_7edb7f:
fld dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
