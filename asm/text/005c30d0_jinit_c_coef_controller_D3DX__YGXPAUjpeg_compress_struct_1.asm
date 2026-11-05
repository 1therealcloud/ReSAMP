.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jround_up@D3DX@@YGJJJ@Z:near
extern ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:near
public ?jinit_c_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5c3117
public loc_5c3164
public loc_5c31cf
.text segment byte public use32 'CODE'
?jinit_c_coef_controller@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 4]
push 050h
push 1
push edi
call dword ptr [eax]
mov ebx, eax
mov al, byte ptr [esp + 020h]
add esp, 0Ch
test al, al
mov dword ptr [edi + 0148h], ebx
mov dword ptr [ebx], offset ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
je short loc_5c3164
mov eax, dword ptr [edi + 03Ch]
test eax, eax
mov esi, dword ptr [edi + 044h]
mov dword ptr [esp + 014h], 0
jle near ptr loc_5c31cf
add esi, 0Ch
add ebx, 040h
push ebp
loc_5c3117:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 014h]
mov ebp, dword ptr [edi + 4]
push eax
push eax
push ecx
call near ptr ?jround_up@D3DX@@YGJJJ@Z
mov edx, dword ptr [esi - 4]
add esp, 8
push eax
mov eax, dword ptr [esi + 010h]
push edx
push eax
call near ptr ?jround_up@D3DX@@YGJJJ@Z
add esp, 8
push eax
push 0
push 1
push edi
call dword ptr [ebp + 014h]
mov dword ptr [ebx], eax
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [edi + 03Ch]
add esp, 018h
inc eax
add ebx, 4
add esi, 054h
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jl short loc_5c3117
pop ebp
pop edi
pop esi
pop ebx
ret
loc_5c3164:
mov ecx, dword ptr [edi + 4]
push 0500h
push 1
push edi
call dword ptr [ecx + 4]
lea edx, [eax + 080h]
lea ecx, [eax + 0100h]
mov dword ptr [ebx + 01Ch], edx
mov dword ptr [ebx + 020h], ecx
lea edx, [eax + 0180h]
lea ecx, [eax + 0200h]
mov dword ptr [ebx + 024h], edx
mov dword ptr [ebx + 028h], ecx
lea edx, [eax + 0280h]
lea ecx, [eax + 0300h]
mov dword ptr [ebx + 02Ch], edx
mov dword ptr [ebx + 030h], ecx
mov dword ptr [ebx + 018h], eax
lea edx, [eax + 0380h]
lea ecx, [eax + 0400h]
add esp, 0Ch
add eax, 0480h
mov dword ptr [ebx + 034h], edx
mov dword ptr [ebx + 038h], ecx
mov dword ptr [ebx + 03Ch], eax
mov dword ptr [ebx + 040h], 0
loc_5c31cf:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
