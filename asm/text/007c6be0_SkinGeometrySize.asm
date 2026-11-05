.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpSkinGeometryNativeSize:near
extern __rpSkinSplitDataStreamGetSize:near
extern unk_c978a8:byte
public _SkinGeometrySize
public loc_7c6c21
public loc_7c6c2a
.text segment byte public use32 'CODE'
_SkinGeometrySize:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c978a8]
xor eax, eax
mov ecx, dword ptr [ecx + edx*1]
test ecx, ecx
je short loc_7c6c2a
test dword ptr [edx + 8], 01000000h
jne short loc_7c6c21
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [ecx]
shl edx, 6
lea eax, [eax + eax*4]
push esi
push ecx
lea edx, [edx + eax*4]
mov eax, dword ptr [ecx + 4]
lea esi, [edx + eax*1 + 4]
call near ptr __rpSkinSplitDataStreamGetSize
add esp, 4
add esi, eax
mov eax, esi
pop esi
ret
loc_7c6c21:
push edx
call near ptr __rpSkinGeometryNativeSize
add esp, 4
loc_7c6c2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
