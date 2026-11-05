.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c6628
public loc_5c6640
public loc_5c6656
.text segment byte public use32 'CODE'
?select_scan_parameters@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
cmp dword ptr [esi + 03Ch], 4
jle short loc_5c6628
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 01Ah
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 03Ch]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
mov dword ptr [eax + 01Ch], 4
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c6628:
mov eax, dword ptr [esi + 03Ch]
xor edx, edx
test eax, eax
mov dword ptr [esi + 0E4h], eax
jle short loc_5c6656
xor ecx, ecx
lea eax, [esi + 0E8h]
push ebp
loc_5c6640:
mov ebp, dword ptr [esi + 044h]
add ebp, ecx
mov dword ptr [eax], ebp
mov ebp, dword ptr [esi + 03Ch]
inc edx
add eax, 4
add ecx, 054h
cmp edx, ebp
jl short loc_5c6640
pop ebp
loc_5c6656:
mov dword ptr [esi + 012Ch], 0
mov dword ptr [esi + 0130h], 03Fh
mov dword ptr [esi + 0134h], 0
mov dword ptr [esi + 0138h], 0
ret
db 090h
.text ends
end
