.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z_0:near
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
extern ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z_0:near
public ?transencode_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z
.text segment byte public use32 'CODE'
?transencode_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAUjvirt_barray_control@1@@Z:
push esi
push edi
push 044h
mov edi, eax
mov eax, dword ptr [edi + 4]
push 1
push edi
call dword ptr [eax]
mov ecx, dword ptr [esp + 018h]
mov esi, eax
mov dword ptr [edi + 0148h], esi
push 0500h
mov dword ptr [esi], offset ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z_0
mov dword ptr [esi + 4], offset ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z_0
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [edi + 4]
push 1
push edi
call dword ptr [edx + 4]
mov edi, eax
push 0500h
push edi
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
lea eax, [edi + 080h]
lea ecx, [edi + 0100h]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], ecx
lea edx, [edi + 0180h]
lea eax, [edi + 0200h]
lea ecx, [edi + 0280h]
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 028h], edx
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], ecx
lea edx, [edi + 0300h]
lea eax, [edi + 0380h]
lea ecx, [edi + 0400h]
add edi, 0480h
add esp, 020h
mov dword ptr [esi + 040h], edi
pop edi
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], ecx
pop esi
ret
db 090h
.text ends
end
