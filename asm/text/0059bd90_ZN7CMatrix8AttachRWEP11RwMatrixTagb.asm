.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZN7CMatrix8AttachRWEP11RwMatrixTagb
public loc_59bdaa
public loc_59bdc5
.text segment byte public use32 'CODE'
_ZN7CMatrix8AttachRWEP11RwMatrixTagb:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test eax, eax
je short loc_59bdaa
mov ecx, dword ptr [esi + 044h]
test ecx, ecx
je short loc_59bdaa
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_59bdaa:
mov eax, dword ptr [esp + 8]
test eax, eax
movzx ecx, byte ptr [esp + 0Ch]
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], ecx
je short loc_59bdc5
push eax
mov ecx, esi
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
loc_59bdc5:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
