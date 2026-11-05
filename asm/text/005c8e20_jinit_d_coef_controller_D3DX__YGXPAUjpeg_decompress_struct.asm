.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_5C8E10:near
extern sub_5c8b40:near
extern sub_5c8b60:near
extern sub_5c8b70:near
public ?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z
public loc_5c8e64
.text segment byte public use32 'CODE'
?jinit_d_coef_controller@D3DX@@YGXPAUjpeg_decompress_struct@1@H@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 4]
push 048h
push 1
push edi
call dword ptr [eax]
mov esi, eax
mov al, byte ptr [esp + 01Ch]
add esp, 0Ch
test al, al
mov dword ptr [edi + 0188h], esi
mov dword ptr [esi], offset sub_5c8b40
mov dword ptr [esi + 8], offset sub_5c8b60
je short loc_5c8e64
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 030h
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 4
pop edi
pop esi
ret
loc_5c8e64:
mov eax, dword ptr [edi + 4]
push 0500h
push 1
push edi
call dword ptr [eax + 4]
lea ecx, [eax + 080h]
mov dword ptr [esi + 024h], ecx
lea edx, [eax + 0100h]
mov dword ptr [esi + 028h], edx
lea ecx, [eax + 0180h]
mov dword ptr [esi + 02Ch], ecx
lea edx, [eax + 0200h]
mov dword ptr [esi + 030h], edx
lea ecx, [eax + 0280h]
mov dword ptr [esi + 034h], ecx
lea edx, [eax + 0300h]
mov dword ptr [esi + 038h], edx
mov dword ptr [esi + 020h], eax
lea ecx, [eax + 0380h]
lea edx, [eax + 0400h]
add esp, 0Ch
mov dword ptr [esi + 03Ch], ecx
mov dword ptr [esi + 040h], edx
add eax, 0480h
mov dword ptr [esi + 044h], eax
pop edi
mov dword ptr [esi + 4], offset dummy_5C8E10
mov dword ptr [esi + 0Ch], offset sub_5c8b70
mov dword ptr [esi + 010h], 0
pop esi
ret
.text ends
end
