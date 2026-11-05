.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity16AttachToRwObjectEP8RwObjectb:near
extern _ZN7CEntity18DetachFromRwObjectEv:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZN12CDummyObject16UpdateFromObjectEP7CObject
public loc_59ebbb
public loc_59ebc3
public loc_59ebe8
public loc_59ebef
public loc_59ec26
public loc_59ec27
.text segment byte public use32 'CODE'
_ZN12CDummyObject16UpdateFromObjectEP7CObject:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
or ecx, 081h
mov dword ptr [esi + 01Ch], ecx
or dword ptr [edi + 01Ch], 02000h
mov eax, dword ptr [edi + 018h]
push 0
push eax
mov ecx, esi
call near ptr _ZN7CEntity16AttachToRwObjectEP8RwObjectb
and dword ptr [edi + 01Ch], 0FFFFDFFFh
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_59ebc3
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_59ebbb
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_59ebc3
loc_59ebbb:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_59ebc3:
mov ecx, edi
call near ptr _ZN7CEntity18DetachFromRwObjectEv
mov al, byte ptr [edi + 02Eh]
test al, al
jbe short loc_59ec27
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
movzx eax, al
push ebx
cmp byte ptr [eax + edx*1], 0
jns short loc_59ebe8
xor eax, eax
jmp short loc_59ebef
loc_59ebe8:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
loc_59ebef:
mov cl, byte ptr [eax + 02Fh]
test cl, cl
je short loc_59ec26
mov ebx, dword ptr [esi + 01Ch]
mov eax, dword ptr [edi + 01Ch]
xor eax, ebx
and eax, 0200h
mov ecx, ebx
xor ecx, eax
mov dword ptr [esi + 01Ch], ecx
mov eax, dword ptr [edi + 01Ch]
xor eax, ecx
and eax, 080h
xor eax, ecx
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr [edi + 01Ch]
xor ecx, eax
and ecx, 1
xor ecx, eax
mov dword ptr [esi + 01Ch], ecx
loc_59ec26:
pop ebx
loc_59ec27:
mov edx, dword ptr [edi + 030h]
mov dword ptr [esi + 030h], edx
mov dword ptr [edi + 030h], 0
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
